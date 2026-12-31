#!/usr/bin/env bash

set -euo pipefail

usage() {
    printf '\nUsage: deployHomepage.sh -k <pem key file> -h <hostname>\n\n' >&2
}

key=''
hostname=''

while getopts 'k:h:' flag; do
    case "$flag" in
        k) key=$OPTARG ;;
        h) hostname=$OPTARG ;;
        *) usage; exit 1 ;;
    esac
done

if [[ -z "$key" || -z "$hostname" ]]; then
    printf '\nMissing required parameter.\n' >&2
    usage
    exit 1
fi

if [[ ! -r "$key" ]]; then
    printf 'Cannot read SSH key file: %s\n' "$key" >&2
    exit 1
fi

for command in npm tar scp ssh; do
    if ! command -v "$command" >/dev/null 2>&1; then
        printf 'Required command not found: %s\n' "$command" >&2
        exit 1
    fi
done

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
project_dir=$(cd -- "$script_dir/.." && pwd)
archive=$(mktemp "${TMPDIR:-/tmp}/homepage-deploy.XXXXXX.tar.gz")
remote="ubuntu@$hostname"
remote_archive="/tmp/homepage-deploy.$$.tar.gz"

cleanup() {
    rm -f -- "$archive"
}
trap cleanup EXIT

printf '\n----> Installing locked dependencies\n'
(cd -- "$project_dir" && npm ci)

printf '\n----> Building the homepage\n'
(cd -- "$project_dir" && npm run build)

dist_dir="$project_dir/dist"
if [[ ! -d "$dist_dir" || ! -f "$dist_dir/index.html" ]]; then
    printf 'Build output is missing: %s/index.html\n' "$dist_dir" >&2
    exit 1
fi

tar -czf "$archive" -C "$dist_dir" .

printf '\n----> Uploading homepage bundle to %s\n' "$hostname"
scp -i "$key" "$archive" "$remote:$remote_archive"

printf '\n----> Installing homepage bundle at /srv/www/homepage on %s\n' "$hostname"
ssh -i "$key" "$remote" bash -s -- "$remote_archive" <<'ENDSSH'
set -euo pipefail

remote_archive=$1
target=/srv/www/homepage
stage=''
backup="/srv/www/.homepage.backup.$$"

cleanup() {
    if [[ -n "$stage" ]]; then
        sudo rm -rf -- "$stage"
    fi
    if [[ -d "$backup" && ! -e "$target" ]]; then
        sudo mv -- "$backup" "$target"
    fi
    rm -f -- "$remote_archive"
}
trap cleanup EXIT

sudo install -d -o root -g root -m 0755 /srv/www
stage=$(sudo mktemp -d /srv/www/.homepage.deploy.XXXXXX)
sudo tar -xzf "$remote_archive" -C "$stage"
sudo chmod -R u=rwX,go=rX "$stage"

if [[ -e "$target" ]]; then
    sudo mv -- "$target" "$backup"
fi

if ! sudo mv -- "$stage" "$target"; then
    if [[ -d "$backup" && ! -e "$target" ]]; then
        sudo mv -- "$backup" "$target"
    fi
    exit 1
fi
stage=''

if [[ -d "$backup" ]]; then
    sudo rm -rf -- "$backup"
fi

rm -f -- "$remote_archive"
trap - EXIT
ENDSSH

printf '\n----> Homepage deployed successfully to %s:/srv/www/homepage\n' "$hostname"
