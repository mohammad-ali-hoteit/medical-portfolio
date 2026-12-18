import { useEffect,  useState } from 'react'
import Navbar from './components/Navbar'
import HeroSection from './components/HeroSection'
import AboutSection from './components/AboutSection'
import StatsSection from './components/StatsSection'
import ServicesSection from './components/ServicesSection'
import ScrollTopButton from './components/ScrollTopButton'
import AppointmentSection from './components/AppointmentSection'


export default function App() {
  const [portfolio, setPortfolio] = useState(null)
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('')

  useEffect(() => {
    const controller = new AbortController()

    async function loadPortfolio() {
      try {
        const response = await fetch('/api/portfolio.php', {signal: controller.signal})
        const result = await response.json()

        if (!response.ok || !result.success) {
          throw new Error(result.message || 'Failed to load portfolio data')
        }

        setPortfolio(result.data)
        setError('')
      } catch (err) {
        if(err.name !== 'AbortError') {
          setError(err.message || 'Unable to connect to the server')
        }
      } finally {
        if(!controller.signal.aborted) {
          setLoading(false)
        }
      }
    }

    loadPortfolio()

    return () => controller.abort()
  }, [])

  return (
    <>
      <Navbar />

      <main className="medilab-main">
        {loading && (
          <div className="container py-5 text-center">
            <div className="spinner-border text-primary" role="status">
              <span className="visually-hidden">Loading Medilab content...</span>
            </div>
          </div>
        )}

        {!loading && error && (
          <div className="container py-5">
            <div className="alert alert-danger mb-0" role="alert">
              {error}
            </div>
          </div>
        )}

        {!loading && !error && portfolio && (
          <>
            <HeroSection 
              hero={portfolio.hero}
              features={portfolio.hero_features}
            />

            <AboutSection
              about={portfolio.about}
              features={portfolio.about_features}
            />

            <StatsSection stats={portfolio.stats} />

            <ServicesSection 
              header={portfolio.section_headers?.services}
              services={portfolio.services}
            />

            <AppointmentSection 
              header={portfolio.section_headers?.appointment}
              departments={portfolio.departments}
              doctors={portfolio.doctors}
            />
          </>
        )}
      </main>

      <ScrollTopButton />
    </>
  )
}