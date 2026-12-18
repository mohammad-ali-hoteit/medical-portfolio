# Medilab — Dynamic Medical Portfolio

A responsive medical clinic portfolio and appointment booking web application built for **VioletPro Virtual Work Experience (December 2026)**, featuring a **React + Vite + Bootstrap 5** client frontend powered by a **Native PHP PDO JSON API** and a normalized **MySQL** database.

---

## Tech Stack

- **Frontend:** React 19, Vite, Bootstrap 5, Bootstrap Icons (`bootstrap-icons`), Custom CSS tokens (`medilab.css`)
- **Backend:** Native PHP 8.2+ (`strict_types=1`, PDO prepared statements, JSON REST API)
- **Database:** MySQL / MariaDB (`medilab_portfolio` — 10-table normalized schema with foreign-key constraints)

---

## Key Features

- **4 Dynamic Database-Backed Sections:**
  - **Hero Section:** Dynamic welcome banner, background image, `"Why Choose Medilab?"` card, and 3 feature highlight cards loaded from MySQL.
  - **About & Stats Sections:** Dynamic clinic overview photo, mission text, 3 feature highlights, and 4 real-time stat cards (`Doctors`, `Departments`, `Research Labs`, `Awards`).
  - **Services Section:** Dynamic section header and 6 service cards arranged in a responsive grid (`3x2` desktop, `2x3` tablet, `1-col` mobile) with Medilab blue hover transitions.
  - **Appointment Booking:** Cascading **Department -> Doctor** dropdowns filtered dynamically from active MySQL records, submitting JSON `POST` requests with server-side validation and database persistence in `appointments`.
- **Responsive UX & Polish:** Scroll-spy active link underline in the fixed navbar, dark-backdrop mobile navigation drawer, smooth anchor scrolling, and a floating scroll-to-top button.

---

## Folder Structure

```text
medical-portfolio/
├── backend/
│   ├── api/
│   │   ├── appointments.php    # POST /api/appointments.php (validation & DB insert)
│   │   └── portfolio.php       # GET  /api/portfolio.php (all active page sections & lists)
│   ├── assets/images/          # hero-bg.jpg, about.jpg
│   ├── config/
│   │   └── database.php        # Strict PDO MySQL connection (UTF8MB4)
│   ├── database/
│   │   └── schema.sql          # 10-table schema + realistic English seed data
│   └── includes/
│       └── response.php        # CORS headers, JSON response helper & body parser
├── frontend/
│   ├── index.html              # Google Fonts (Poppins, Raleway, Roboto) & root mount
│   ├── package.json            # React, Vite, Bootstrap 5, Bootstrap Icons, ESLint
│   ├── vite.config.js          # Dev proxy (/api & /assets -> http://localhost:8000)
│   └── src/
│       ├── components/         # Navbar, Hero, About, Stats, Services, Appointment, ScrollTopButton
│       ├── styles/medilab.css  # Medilab design tokens, section & responsive styles
│       ├── utils/iconMap.js    # MySQL icon_key -> Bootstrap Icons class mapping
│       ├── App.jsx             # Portfolio API loader & full page composition
│       └── main.jsx            # Bootstrap + CSS cascade entry point
├── .gitignore
└── README.md
```

---

## Database Schema (`medilab_portfolio`)

10 tables defined in `backend/database/schema.sql`:
1. `hero_section` — Main title, subtitle, `"Why Choose"` content, CTA label, background path
2. `hero_features` — Hero icon cards (`icon_key`, `title`, `description`, `display_order`, `is_active`)
3. `about_section` — About heading, overview description, clinic image path
4. `about_features` — About icon list items (`display_order`, `is_active`)
5. `stats` — Numeric metric cards (`stat_value`, `label`, `icon_key`)
6. `section_headers` — Shared titles/subtitles keyed by `section_key` (`services`, `appointment`)
7. `services` — Service cards (`icon_key`, `title`, `description`, `display_order`, `is_active`)
8. `departments` — Active medical departments (`id`, `name`, `display_order`, `is_active`)
9. `doctors` — Active specialists linked via `department_id` (`ON DELETE RESTRICT`)
10. `appointments` — Patient booking submissions (`patient_name`, `patient_email`, `patient_phone`, `appointment_date`, `department_id`, `doctor_id`, `message`, `status`)

---

## REST JSON API Endpoints

- **`GET /api/portfolio.php`**
  Returns `{ success: true, data: { hero, hero_features, about, about_features, stats, section_headers, services, departments, doctors } }` for active records ordered by `display_order`.
- **`POST /api/appointments.php`**
  Accepts JSON `{ patient_name, patient_email, patient_phone, appointment_date, department_id, doctor_id, message }`, validates fields (`DateTime` `Y-m-d\TH:i`, email format, string lengths, active department/doctor match), inserts into `appointments`, and returns `201 Created` (`422` on validation failure, `405` on non-POST, `500` on DB error).

---

## Local Setup & Running

### 1. Import the MySQL Database (XAMPP)
1. Start **MySQL** (and Apache for phpMyAdmin) in XAMPP Control Panel.
2. Open `http://localhost/phpmyadmin`.
3. Go to the **Import** tab, select `backend/database/schema.sql`, and click **Import** to create and seed `medilab_portfolio`.
4. Check `backend/config/database.php` if your MySQL credentials differ from default XAMPP (`127.0.0.1:3306`, user `root`, empty password).

### 2. Start the PHP Backend Server
From the repository root (`medical-portfolio/`):
```powershell
php -S localhost:8000 -t backend
```
*(Or using XAMPP's PHP executable path directly on Windows.)*

### 3. Install & Start the React Frontend
In a second terminal inside `medical-portfolio/frontend/`:
```powershell
npm install
npm run dev
```
Open **`http://localhost:5173`** in your browser. Vite proxies `/api/*` and `/assets/*` automatically to `http://localhost:8000`.

### 4. Lint & Production Build Check
```powershell
cd frontend
npm run lint
npm run build
```
