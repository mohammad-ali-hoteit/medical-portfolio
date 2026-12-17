import { getIconClass } from '../utils/iconMap'

export default function StatsSection({stats = []}) {
    if (!stats.length) {
        return null
    }

    return (
        <section id="stats" className="medilab-section medilab-stats">
            <div className="container">
                <div className="row gy-5">
                    {stats.map((stat) => (
                        <div key={stat.id} className="col-lg-3 col-md-6">
                            <div className="medilab-stat-card">
                                <span className="medilab-stat-icon">
                                    <i className={getIconClass(stat.icon_key)} aria-hidden="true"></i>
                                </span>
                                <span className="medilab-stat-value">{stat.stat_value}</span>
                                <p className="medilab-stat-label">{stat.label}</p>
                            </div>
                        </div>
                    ))}
                </div>
            </div>
        </section>
    )
}