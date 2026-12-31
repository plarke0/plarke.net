import React from 'react';
import { Link } from 'react-router-dom';
import ReactiveNavLink from './reactiveNavLink';

export default function Header() {
    return (
        <header className='container d-flex flex-column flex-sm-row justify-content-between align-items-center border-bottom mb-3'>
            <Link to='/' className='mb-1 text-dark text-decoration-none'>
                <h1>Plarke.net</h1>
            </Link>
            <nav aria-label='Main navigation'>
                <ul className='nav mb-1 justify-content-center'>
                    <ReactiveNavLink destination='/' title='Home' />
                    <ReactiveNavLink destination='/about' title='About' />
                </ul>
            </nav>
        </header>
    );
}
