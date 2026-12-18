CREATE DATABASE IF NOT EXISTS medilab_portfolio
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE medilab_portfolio;

CREATE TABLE IF NOT EXISTS hero_section (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    subtitle VARCHAR(255) NOT NULL,
    why_title VARCHAR(150) NOT NULL,
    why_description TEXT NOT NULL,
    why_cta_text VARCHAR(80) NOT NULL DEFAULT 'Learn More',
    bg_image_path VARCHAR(255) NOT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS hero_features (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    icon_key VARCHAR(40) NOT NULL DEFAULT 'clipboard',
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS about_section (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    image_path VARCHAR(255) NOT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS about_features (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    icon_key VARCHAR(40) NOT NULL DEFAULT 'vial',
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS stats (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    icon_key VARCHAR(40) NOT NULL DEFAULT 'user-doctor',
    stat_value INT UNSIGNED NOT NULL,
    label VARCHAR(80) NOT NULL,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS section_headers (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    section_key VARCHAR(50) NOT NULL UNIQUE,
    title VARCHAR(120) NOT NULL,
    subtitle VARCHAR(255) NOT NULL,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS services (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    icon_key VARCHAR(40) NOT NULL DEFAULT 'heart-pulse',
    title VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS departments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS doctors (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_id INT UNSIGNED NOT NULL,
    name VARCHAR(120) NOT NULL,
    display_order INT UNSIGNED NOT NULL DEFAULT 1,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_doctors_dept_active (department_id, is_active),
    CONSTRAINT fk_doctors_department
        FOREIGN KEY (department_id) REFERENCES departments(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS appointments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    department_id INT UNSIGNED NOT NULL,
    doctor_id INT UNSIGNED NOT NULL,
    patient_name VARCHAR(120) NOT NULL,
    patient_email VARCHAR(150) NOT NULL,
    patient_phone VARCHAR(40) NOT NULL,
    appointment_date DATETIME NOT NULL,
    message TEXT NULL,
    status ENUM('pending', 'confirmed', 'cancelled') NOT NULL DEFAULT 'pending',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_appointments_date (appointment_date),
    CONSTRAINT fk_appointments_department
        FOREIGN KEY (department_id) REFERENCES departments(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_appointments_doctor
        FOREIGN KEY (doctor_id) REFERENCES doctors(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


INSERT INTO hero_section (id, title, subtitle, why_title, why_description, why_cta_text, bg_image_path) VALUES
    (
        1,
        'WELCOME TO MEDILAB',
        'Trusted, patient-centered healthcare delivered by experienced specialists using modern medical technology.',
        'Why Choose Medilab?',
        'At Medilab, we combine board-certified physicians, advanced diagnostic laboratories, and compassionate care under one roof. From preventive checkups to specialized treatment plans, our medical team is dedicated to delivering accurate diagnoses and comfortable recovery for every patient and family.',
        'Learn More',
        'assets/images/hero-bg.jpg'
    );

INSERT INTO hero_features (icon_key, title, description, display_order, is_active) VALUES
    ('clipboard', 'Digital Medical Records', 'Secure, organized access to your lab results, prescriptions, and visit history across every department.', 1, 1),
    ('gem', 'Modern Diagnostic Care', 'Precision imaging and certified laboratory equipment designed for fast, accurate clinical decisions.', 2, 1),
    ('inbox', '24/7 Care Coordination', 'Dedicated support for urgent consultations, specialist referrals, and seamless post-visit follow-ups.', 3, 1);

INSERT INTO about_section (id, title, description, image_path) VALUES
    (
        1,
        'About Us',
        'Medilab is a multidisciplinary medical center committed to accessible, evidence-based healthcare. Our physicians, nurses, and laboratory specialists collaborate closely to provide accurate diagnostics, clear communication, and personalized treatment in a calm, modern environment.',
        'assets/images/about.jpg'
    );

INSERT INTO about_features (icon_key, title, description, display_order, is_active) VALUES
    ('vial', 'Certified Clinical Laboratories', 'In-house blood work, pathology, and screening panels processed under strict quality standards with rapid turnaround.', 1, 1),
    ('pump-medical', 'Personalized Treatment Plans', 'Evidence-based therapies and medication management tailored to each individual medical history and recovery goal.', 2, 1),
    ('heart-pulse', 'Preventive & Emergency Care', 'Comprehensive routine checkups alongside coordinated specialist care whenever urgent medical needs arise.', 3, 1);

INSERT INTO stats (icon_key, stat_value, label, display_order, is_active) VALUES
    ('user-doctor', 85, 'Doctors', 1, 1),
    ('hospital', 18, 'Departments', 2, 1),
    ('flask', 12, 'Research Labs', 3, 1),
    ('award', 150, 'Awards', 4, 1);

INSERT INTO section_headers (section_key, title, subtitle) VALUES
    ('services', 'Services', 'Comprehensive medical specialties and diagnostic services designed around patient safety and comfort.'),
    ('appointment', 'Appointment', 'Schedule your consultation online by choosing your preferred date, department, and specialist.');

INSERT INTO services (icon_key, title, description, display_order, is_active) VALUES
    ('heart-pulse', 'Cardiology & Heart Care', 'Preventive heart screenings, ECG monitoring, and specialized treatment for cardiovascular conditions.', 1, 1),
    ('pills', 'Clinical Pharmacy', 'Safe medication dispensing, dosage counseling, and interaction reviews coordinated directly with your physician.', 2, 1),
    ('hospital-user', 'Outpatient Consultations', 'Convenient appointments across internal medicine and specialty clinics with coordinated care teams.', 3, 1),
    ('dna', 'Diagnostic Laboratory', 'Accurate blood chemistry, microbiology, and preventive screening panels with fast digital reporting.', 4, 1),
    ('wheelchair', 'Physical Rehabilitation', 'Guided physiotherapy and post-surgery recovery programs designed to restore strength, balance, and mobility.', 5, 1),
    ('notes-medical', 'Preventive Health Checkups', 'Annual physical exams, chronic condition monitoring, and wellness evaluations for patients of all ages.', 6, 1);

INSERT INTO departments (id, name, display_order, is_active) VALUES
    (1, 'Cardiology', 1, 1),
    (2, 'Neurology', 2, 1),
    (3, 'Hepatology', 3, 1),
    (4, 'Pediatrics', 4, 1),
    (5, 'Eye Care', 5, 1);

INSERT INTO doctors (department_id, name, display_order, is_active) VALUES
    (1, 'Dr. David Miller', 1, 1),
    (1, 'Dr. Nadia Mansour', 2, 1),
    (2, 'Dr. Sarah Johnson', 1, 1),
    (2, 'Dr. Rami Khoury', 2, 1),
    (3, 'Dr. William Anderson', 1, 1),
    (3, 'Dr. Maya Haddad', 2, 1),
    (4, 'Dr. Amanda Jepson', 1, 1),
    (4, 'Dr. Karim Saleh', 2, 1),
    (5, 'Dr. Layla Fares', 1, 1),
    (5, 'Dr. Omar Darwish', 2, 1);
