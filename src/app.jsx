import 'bootstrap/dist/css/bootstrap.min.css';
import React from 'react';
import { BrowserRouter, Route, Routes } from 'react-router-dom';
import PageMeta from './app-components/pageMeta';
import Header from './app-components/header';
import Footer from './app-components/footer';
import About from './about/about';
import Home from './home/home';
import NotFound from './app-components/notFound';

export default function App() {
    return (
        <BrowserRouter>
            <PageMeta />
            <Header />

            <Routes>
                <Route path='/' element={<Home />} />
                <Route path='/about' element={<About />} />
                <Route path='*' element={<NotFound />} />
            </Routes>

            <Footer />
        </BrowserRouter>
    );
}
