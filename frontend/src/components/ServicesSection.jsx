import { getIconClass } from '../utils/iconMap'

export default function ServicesSection({header, services = []}) {
    if(!services.length) {
        return null
    }

    return (
        <section id="services" className="medilab-section">
            <div className="container">

                <div className="medilab-section-title">
                    <h2>{header?.title || 'Services'}</h2>
                    <p>{header?.subtitle}</p>
                </div>

                <div className="row gy-4">
                    {services.map((service) => (
                        <div key={service.id} className="col-lg-4 col-md-6">
                            <div className="medilab-service-card">

                                <div className="medilab-service-icon">
                                    <i className={getIconClass(service.icon_key)} aria-hidden="true"></i>
                                </div>
                                <h3>{service.title}</h3>
                                <p>{service.description}</p>
                            </div>
                        </div>
                    ))}
                </div>
            </div>
        </section>
    )
}