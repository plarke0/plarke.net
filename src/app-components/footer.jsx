import React from 'react';

export default function Footer() {
    return (
        <div className='container'>
            <footer className='row justify-content-between border-top mt-3 py-2'>
                <p className='col mb-0 text-start'>Preston Clarke</p>
                <p className='col mb-0 text-end'>
                    <a
                        href='https://github.com/plarke0/startup'
                        className='text-decoration-none link-dark'
                    >
                        GitHub
                    </a>
                </p>
            </footer>
        </div>
    );
}
