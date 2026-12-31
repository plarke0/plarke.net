import React, { useEffect } from 'react';
import { useLocation } from 'react-router-dom';

const pageTitles = {
    '/': 'Plarke.net',
    '/about': 'Plarke.net | About',
};

export default function PageMeta() {
    const { pathname } = useLocation();

    useEffect(() => {
        document.title = pageTitles[pathname] || 'Plarke.net | Not Found';
    }, [pathname]);

    return null;
}
