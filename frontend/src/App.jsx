import { useEffect,  useState } from 'react'
import Navbar from './components/Navbar'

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
          <section className="container py-5">
            <div className="p-4 bg-light rounded border">
              <h2 className="h4 mb-2">
                {portfolio.hero?.title}
              </h2>
              <p className="text-muted mb-0">
                Loaded {portfolio.services?.length ?? 0} services,{' '}
                {portfolio.departments?.length ?? 0} departments, and{' '}
                {portfolio.doctors?.length ?? 0} doctors from MySQL
              </p>
            </div>
          </section>
        )}
      </main>
    </>
  )
}