import React from 'react';
import ProjectCard from './projectCard';
import projects from './projects';

export default function Home() {
    return (
        <main className='container' aria-labelledby='projects-heading'>
            <h2 id='projects-heading' className='mb-3'>Projects</h2>
            <div className='row row-cols-1 row-cols-md-2 row-cols-lg-3 g-3'>
                {projects.map((project) => (
                    <ProjectCard key={project.href} {...project} />
                ))}
            </div>
        </main>
    );
}
