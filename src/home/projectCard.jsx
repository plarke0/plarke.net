import React from 'react';

export default function ProjectCard({ title, description, href, image, imageAlt }) {
    const hideUnavailableImage = (event) => {
        event.currentTarget.hidden = true;
    };

    return (
        <article className='col rounded-3'>
            <a
                className='card h-100 text-decoration-none text-dark shadow-sm'
                href={href}
                aria-label={`Open ${title}`}
            >
                {image && (
                    <img
                        className='card-img'
                        src={image}
                        alt={imageAlt}
                        onError={hideUnavailableImage}
                    />
                )}
            </a>
        </article>
    );
}
