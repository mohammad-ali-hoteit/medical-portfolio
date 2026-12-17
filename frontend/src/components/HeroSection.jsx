import { getIconClass } from '../utils/iconMap'

export default function HeroSection({ hero, features = []}) {
    if (!hero) {
        return null
    }

    const bgPath = hero.bg_image_path?.startsWith('/')
        ? hero.bg_image_path
        : `/${hero.bg_image_path || ''}`

    return (
        <section
            id="hero"
            className="medilab-hero"
            style={hero.bg_image_path ? { backgroundImage: `url("${bgPath}")`} : undefined}
        >
            <div className="container">
                <div className="medilab-hero-welcome">
                    <h2 className="medilab-hero-title">
                        {hero.title}
                    </h2>
                    <p className="medilab-hero-subtitle mb-0">
                        {hero.subtitle}
                    </p>
                </div>

                <div className="row gy-4 mt-4 align-items-stretch">
                    <div className="col-lg-4 d-flex align-items-stretch">
                        <div className="medilab-why-box">
                            <h3>{hero.why_title}</h3>
                            <p>{hero.why_description}</p>
                            <div className="text-center">
                                <a 
                                    href="#hero"
                                    onClick={(e) => e.preventDefault()}
                                    aria-disabled="true"
                                    className="medilab-more-btn"
                                >
                                    <span>{hero.why_cta_text}</span>{' '}
                                    <i className="bi bi-chevron-right" aria-hidden="true"></i>
                                </a>
                            </div>
                        </div>
                    </div>

                    <div className="col-lg-8 d-flex align-items-stretch">
                        <div className="d-flex flex-column justify-content-center w-100">
                            <div className="row gy-4">
                                {features.map((feature) => (
                                    <div key={feature.id} className="col-xl-4 d-flex align-items-stretch">
                                        <div className="medilab-icon-box">
                                            <i className={getIconClass(feature.icon_key)} aria-hidden="true"></i>
                                            <h4>{feature.title}</h4>
                                            <p>{feature.description}</p>
                                        </div>
                                    </div>
                                ))}
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    )
}