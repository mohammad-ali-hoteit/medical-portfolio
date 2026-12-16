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
        'We are team of talented designers making websites with Bootstrap',
        'Why Choose Medilab?',
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Duis aute irure dolor in reprehenderit Asperiores dolores sed et. Tenetur quia eos. Autem tempore quibusdam vel necessitatibus optio ad corporis.',
        'Learn More',
        'assets/images/hero-bg.jpg'
    );

INSERT INTO hero_features (icon_key, title, description, display_order, is_active) VALUES
    ('clipboard', 'Corporis voluptates officia eiusmod', 'Consequuntur sunt aut quasi enim aliquam quae harum pariatur laboris nisi ut aliquip', 1, 1),
    ('gem', 'Ullamco laboris ladore pan', 'Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt', 2, 1),
    ('inbox', 'Labore consequatur incidid dolore', 'Aut suscipit aut cum nemo deleniti aut omnis. Doloribus ut maiores omnis facere', 3, 1);

INSERT INTO about_section (id, title, description, image_path) VALUES
    (
        1,
        'About Us',
        'Dolor iure expedita id fuga asperiores qui sunt consequatur minima. Quidem voluptas deleniti. Sit quia molestiae quia quas qui magnam itaque veritatis dolores. Corrupti totam ut eius incidunt reiciendis veritatis asperiores placeat.',
        'assets/images/about.jpg'
    );

INSERT INTO about_features (icon_key, title, description, display_order, is_active) VALUES
    ('vial', 'Ullamco laboris nisi ut aliquip consequat', 'Magni facilis facilis repellendus cum excepturi quaerat praesentium libre trade', 1, 1),
    ('pump-medical', 'Magnam soluta odio exercitationem reprehenderi', 'Quo totam dolorum at pariatur aut distinctio dolorum laudantium illo direna pasata redi', 2, 1),
    ('heart-pulse', 'Voluptatem et qui exercitationem', 'Et velit et eos maiores est tempora et quos dolorem autem tempora incidunt maxime veniam', 3, 1);

INSERT INTO stats (icon_key, stat_value, label, display_order, is_active) VALUES
    ('user-doctor', 85, 'Doctors', 1, 1),
    ('hospital', 18, 'Departments', 2, 1),
    ('flask', 12, 'Research Labs', 3, 1),
    ('award', 150, 'Awards', 4, 1);

INSERT INTO section_headers (section_key, title, subtitle) VALUES
    ('services', 'Services', 'Necessitatibus eius consequatur ex aliquid fuga eum quidem sint consectetur velit'),
    ('appointment', 'Appointment', 'Necessitatibus eius consequatur ex aliquid fuga eum quidem sint consectetur velit');

INSERT INTO services (icon_key, title, description, display_order, is_active) VALUES
    ('heart-pulse', 'Nesciunt Mete', 'Provident nihil minus qui consequatur non omnis maiores. Eos accusantium minus dolores iure perferendis tempore et consequatur.', 1, 1),
    ('pills', 'Eosle Commodi', 'Ut autem aut autem non a. Sint sint sit facilis nam iusto sint. Libero corrupti neque eum hic non ut nesciunt dolorem.', 2, 1),
    ('hospital-user', 'Ledo Markt', 'Ut excepturi voluptatem nisi sed. Quidem fuga consequatur. Minus ea aut. Vel qui id voluptas adipisci eos earum corrupti.', 3, 1),
    ('dna', 'Asperiores Commodit', 'Non et temporibus minus omnis sed dolor esse consequatur. Cupiditate sed error ea fuga sit provident adipisci neque.', 4, 1),
    ('wheelchair', 'Velit Doloremque', 'Cumque et suscipit saepe. Est maiores autem enim facilis ut aut ipsam corporis aut. Sed animi at autem alias eius labore.', 5, 1),
    ('notes-medical', 'Dolori Architecto', 'Hic molestias ea quibusdam eos. Fugiat enim doloremque aut neque non et debitis iure. Corrupti recusandae ducimus enim.', 6, 1);

INSERT INTO departments (id, name, display_order, is_active) VALUES
    (1, 'Cardiology', 1, 1),
    (2, 'Neurology', 2, 1),
    (3, 'Hepatology', 3, 1),
    (4, 'Pediatrics', 4, 1),
    (5, 'Eye Care', 5, 1);

INSERT INTO doctors (department_id, name, display_order, is_active) VALUES
    (1, 'Dr. Walter White', 1, 1),
    (1, 'Dr. Nadia Mansour', 2, 1),
    (2, 'Dr. Sarah Jhonson', 1, 1),
    (2, 'Dr. Rami Khoury', 2, 1),
    (3, 'Dr. William Anderson', 1, 1),
    (3, 'Dr. Maya Haddad', 2, 1),
    (4, 'Dr. Amanda Jepson', 1, 1),
    (4, 'Dr. Karim Saleh', 2, 1),
    (5, 'Dr. Layla Fares', 1, 1),
    (5, 'Dr. Omar Darwish', 2, 1);
