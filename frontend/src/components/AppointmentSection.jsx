import { useState } from "react"

const INITIAL_FORM = {
    patient_name: '',
    patient_email: '',
    patient_phone: '',
    appointment_date: '',
    department_id: '',
    doctor_id: '',
    message: '',
}

export default function AppointmentSection({header, departments = [], doctors = []}) {
    const [formData, setFormData] = useState(INITIAL_FORM)
    const [submitting, setSubmitting] = useState(false)
    const [errorMessages, setErrorMessages] = useState([])
    const [successMessage, setSuccessMessage] = useState('')

    const filteredDoctors = doctors.filter((doc) => 
        Number(doc.department_id) === Number(formData.department_id),
    )

    const handleChange = (e) => {
        const {name, value} = e.target

        setFormData((prev) => ({
            ...prev,
            [name]: value,
            ...(name === 'department_id' ? {doctor_id: ''} : {}),
        }))
    }

    const handleSubmit = async (e) => {
        e.preventDefault()
        setSubmitting(true)
        setErrorMessages([])
        setSuccessMessage('')

        try {
            const response = await fetch('/api/appointments.php', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    ...formData,
                    department_id: Number(formData.department_id) || 0,
                    doctor_id: Number(formData.doctor_id) || 0,
                })
            })

            const result = await response.json()

            if(!response.ok || !result.success) {
                const apiErrors = Array.isArray(result.errors) && 
                    result.errors.length > 0 ? 
                        result.errors : 
                        [result.message || 'Could not submit your appointment'];
                
                setErrorMessages(apiErrors)
                return
            }

            setSuccessMessage(result.message)
            setFormData(INITIAL_FORM)

        } catch {
            setErrorMessages(['Unable to reach the server. Please try again'])
        } finally {
            setSubmitting(false)
        }
    }

    return (
        <section id="appointment" className="medilab-section medilab-appointment">
            <div className="container">

                <div className="medilab-section-title">
                    <h2>{header?.title || 'Appointment'}</h2>
                    <p>{header?.subtitle}</p>
                </div>

                <form onSubmit={handleSubmit} className="medilab-appointment-form" noValidate>

                    <div className="row gy-3">
                        <div className="col-md-4">
                            <input 
                                type="text"
                                name="patient_name"
                                value={formData.patient_name}
                                onChange={handleChange}
                                className="form-control"
                                placeholder="Your Name"
                                required
                            />
                        </div>

                        <div className="col-md-4">
                            <input 
                                type="email"
                                name="patient_email"
                                value={formData.patient_email}
                                onChange={handleChange}
                                className="form-control"
                                placeholder="Your Email"
                                required
                            />
                        </div>

                        <div className="col-md-4">
                            <input 
                                type="tel"
                                name="patient_phone"
                                value={formData.patient_phone}
                                onChange={handleChange}
                                className="form-control"
                                placeholder="Your Phone"
                                required
                            />
                        </div>
                    </div>

                    <div className="row gy-3 mt-1">
                        <div className="col-md-4">
                            <input 
                                type="datetime-local"
                                name="appointment_date"
                                value={formData.appointment_date}
                                onChange={handleChange}
                                className="form-control"
                                aria-label="Appointment Date and Time"
                                required
                            />
                        </div>

                        <div className="col-md-4">
                            <select 
                                name="department_id"
                                value={formData.department_id}
                                onChange={handleChange}
                                className="form-select"
                                aria-label="Select Department"
                                required
                            >
                                <option value="">Select Department</option>
                                {departments.map((dept) => (
                                    <option key={dept.id} value={dept.id}>
                                        {dept.name}
                                    </option>
                                ))}
                            </select>
                        </div>

                        <div className="col-md-4">
                            <select 
                                name="doctor_id"
                                value={formData.doctor_id}
                                onChange={handleChange}
                                className="form-select"
                                aria-label="Select Doctor"
                                disabled={!formData.department_id}
                                required
                            >
                                <option value="">{formData.department_id ? 'Select Doctor' : 'Select Department First'}</option>
                                {filteredDoctors.map((doc) => (
                                    <option key={doc.id} value={doc.id}>
                                        {doc.name}
                                    </option>
                                ))}
                            </select>
                        </div>
                    </div>

                    <div className="mt-3">
                        <textarea 
                            name="message"
                            rows={5}
                            value={formData.message}
                            onChange={handleChange}
                            className="form-control"
                            placeholder="Message (Optional)"
                        ></textarea>
                    </div>

                    {errorMessages.length > 0 && (
                        <div className="alert alert-danger mt-3 mb-0" role="alert">
                            <ul className="mb-0 ps-3">
                                {errorMessages.map((msg, index) => (
                                    <li key={index}>{msg}</li>
                                ))}
                            </ul>
                        </div>
                    )}

                    {successMessage && (
                        <div className="alert alert-success mt-3 mb-0" role="alert">
                            {successMessage}
                        </div>
                    )}

                    <div className="text-center mt-4">
                        <button
                            type="submit"
                            disabled={submitting}
                            className="btn btn-primary medilab-cta-btn rounded-pill px-4 py-2"
                        >
                            {submitting ? 'Sending...' : 'Make an Appointment'}
                        </button>
                    </div>
                </form>
            </div>
        </section>
    )
}