import { useState } from 'react'

const NAV_LINKS = [
    {label: 'Home', href: '#hero'},
    {label: 'About', href: '#about'},
    {label: 'Services', href: '#services'},
    {label: 'Appointment', href: '#appointment'},
]

export default function Navbar() {
    const [mobileOpen, setMobileOpen] = useState(false);

    const handleLinkClick = () => {
        setMobileOpen(false)
    }

    return (
        <header id="header" className="medilab-header fixed-top">
            <div className="container d-flex align-items-center justify-content-between">
                <a href="#hero" className="medilab-logo d-flex align-items-center text-decoration-none">
                    <h1 className="sitename m-0">Medilab</h1>
                </a>

                <nav className={`medilab-nav ${mobileOpen ? 'is-open' : ''}`}
                     aria-label="Main navigation"
                >
                    <ul className="medilab-nav-list">
                        {NAV_LINKS.map((link) => (
                            <li key={link.href}>
                                <a href={link.href} onClick={handleLinkClick}>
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
                    <a href="#appointment" className="btn btn-primary medilab-cta-btn rounded-pill">
                        Make an Appointment
                    </a>
                    <button
                        type="button"
                        className="medilab-mobile-toggle d-xl-none"
                        onClick={() => setMobileOpen((prev) => !prev)}
                        aria-label={mobileOpen ? 'Close navigation menu' : 'Open navigation menu'}
                        aria-expanded={mobileOpen}
                    >
                        <i className={`bi ${mobileOpen ? 'bi-x-lg' : 'bi-list'}`} aria-hidden="true"></i>
                    </button>
                </div>
            </div>
        </header>
    )
}