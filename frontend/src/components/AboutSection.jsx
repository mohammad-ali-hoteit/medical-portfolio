import { getIconClass } from '../utils/iconMap'

export default function AboutSection({about, features = []}) {
    if (!about) {
        return null
    }

    const imagePath = about.image_path?.startsWith('/')
        ? about.image_path
        : `/${about.image_path || ''}`

    return (
        <section id="about" className="medilab-section">
            <div className="container">
                <div className="row gy-4 gx-lg-5 align-items-center">
                    <div className="col-lg-6">
                        <div className="position-relative medilab-about-media">
                            {about.image_path && (
                                <img 
                                    src={imagePath}
                                    alt={about.title || 'About Medilab'}
                                    className="img-fluid rounded"
                                />
                            )}

                            <span className="medilab-play-btn" aria-hidden="true">
                                <i className="bi bi-play-fill"></i>
                            </span>
                        </div>
                    </div>

                    <div className="col-lg-6">
                        <h3 className="medilab-about-title">
                            {about.title}
                        </h3>
                        <p className="medilab-about-desc">
                            {about.description}
                        </p>

                        <ul className="medilab-about-list">
                            {features.map((item) => (
                                <li key={item.id} className="medilab-about-item">
                                    <span className="medilab-about-icon">
                                        <i className={getIconClass(item.icon_key)} aria-hidden="true"></i>
                                    </span>
                                    <div>
                                        <h5>{item.title}</h5>
                                        <p>{item.description}</p>
                                    </div>
                                </li>
                            ))}
                        </ul>
                    </div>
                </div>
            </div>
        </section>
    )
}