import { useEffect, useState } from 'react'

const NAV_LINKS = [
    {label: 'Home', href: '#hero'},
    {label: 'About', href: '#about'},
    {label: 'Services', href: '#services'},
    {label: 'Appointment', href: '#appointment'},
]

export default function Navbar() {
    const [mobileOpen, setMobileOpen] = useState(false);
    const [activeHref, setActiveHref] = useState('#hero');

    useEffect(() => {
        const handleScroll = () => {
            const scrollPos = window.scrollY + 140;

            for (let i = NAV_LINKS.length - 1; i >= 0; i -= 1) {
                const section = document.querySelector(NAV_LINKS[i].href);
                if (section && section.offsetTop <= scrollPos) {
                    setActiveHref(NAV_LINKS[i].href);
                    return;
                }
            }

            setActiveHref('#hero');
        };

        window.addEventListener('scroll', handleScroll, {passive: true});
        return () => window.removeEventListener('scroll', handleScroll);
    }, []);

    const handleLinkClick = (href) => {
        setActiveHref(href);
        setMobileOpen(false);
    };

    return (
        <header id="header" className="medilab-header fixed-top">
            <div className="container d-flex align-items-center justify-content-between">
                <a href="#hero" className="medilab-logo d-flex align-items-center text-decoration-none">
                    <h1 className="sitename m-0">Medilab</h1>
                </a>

                {mobileOpen && (
                    <div
                        className="medilab-nav-backdrop d-xl-none"
                        onClick={() => setMobileOpen(false)}
                        aria-hidden="true"
                    />
                )}

                <nav
                    className={`medilab-nav ms-auto me-xl-4 ${mobileOpen ? 'is-open' : ''}`}
                    aria-label="Main navigation"
                >
                    <ul className="medilab-nav-list">
                        {NAV_LINKS.map((link) => (
                            <li key={link.href}>
                                <a
                                    href={link.href}
                                    onClick={() => handleLinkClick(link.href)}
                                    className={activeHref === link.href ? 'is-active' : ''}
                                >
                                    {link.label}
                                </a>
                            </li>
                        ))}

                        <li>
                            <a 
                                href="#hero"
                                onClick={(e) => e.preventDefault()}
                                aria-disabled="true"
                                className="medilab-decorative-link"
                            >
                                Dropdown <i className="bi bi-chevron-down ms-1" aria-hidden="true"></i>
                            </a>
                        </li>
                    </ul>
                </nav>

                <div className="d-flex align-items-center gap-3">
                    <a
                        href="#appointment"
                        onClick={() => handleLinkClick('#appointment')}
                        className="btn btn-primary medilab-cta-btn rounded-pill d-none d-sm-inline-block"
                    >
                        Make an Appointment
                    </a>
                    <button
                        type="button"
                        className="medilab-mobile-toggle d-xl-none"
                        onClick={() => setMobileOpen(true)}
                        aria-label="Open navigation menu"
                        aria-expanded={mobileOpen}
                    >
                        <i className="bi bi-list" aria-hidden="true"></i>
                    </button>
                </div>

                {mobileOpen && (
                    <button
                        type="button"
                        className="medilab-mobile-close d-xl-none"
                        onClick={() => setMobileOpen(false)}
                        aria-label="Close navigation menu"
                    >
                        <i className="bi bi-x-lg" aria-hidden="true"></i>
                    </button>
                )}
            </div>
        </header>
    )
}