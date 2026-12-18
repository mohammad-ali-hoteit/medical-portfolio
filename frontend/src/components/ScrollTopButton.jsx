import { useEffect, useState } from 'react'

export default function ScrollTopButton() {
    const [visible, setVisible] = useState(false)

    useEffect(() => {
        const handleScroll = () => {
            setVisible(window.scrollY > 200)
        }

        handleScroll()

        window.addEventListener('scroll', handleScroll, {passive: true})

        return () => 
            window.removeEventListener('scroll', handleScroll)
    }, [])

    const scrollToTop = () => {
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        })
    }

    return (
        <button
            type="button"
            onClick={scrollToTop}
            aria-label="Scroll to top"
            className={`medilab-scroll-top ${visible ? 'is-visible' : ''}`}
        >
            <i className="bi bi-arrow-up-short" aria-hidden="true"></i>
        </button>
    )
}