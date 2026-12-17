<?php

declare(strict_types=1);

require_once __DIR__ . '/../includes/response.php';

applyCorsHeaders();

if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'GET') {
    sendJson([
        'success' => false,
        'message' => 'Method not allowed.'
    ], 405);
}

require_once __DIR__ . '/../config/database.php';

try {
    $hero = $pdo->query(
        'SELECT id, title, subtitle, why_title, why_description, why_cta_text, bg_image_path
         FROM hero_section
         ORDER BY id ASC
         LIMIT 1'
    )->fetch() ?: null;

    $about = $pdo->query(
        'SELECT id, title, description, image_path
         FROM about_section
         ORDER BY id ASC
         LIMIT 1'
    )->fetch() ?: null;

    $heroFeatures = $pdo->query(
        'SELECT id, icon_key, title, description, display_order
         FROM hero_features
         WHERE is_active = 1
         ORDER BY display_order ASC, id ASC'
    )->fetchAll();

    $aboutFeatures  = $pdo->query(
        'SELECT id, icon_key, title, description, display_order
         FROM about_features
         WHERE is_active = 1
         ORDER BY display_order ASC, id ASC'
    )->fetchAll();

    $stats  = $pdo->query(
        'SELECT id, icon_key, stat_value, label, display_order
         FROM stats
         WHERE is_active = 1
         ORDER BY display_order ASC, id ASC'
    )->fetchAll();

    $services  = $pdo->query(
        'SELECT id, icon_key, title, description, display_order
         FROM services
         WHERE is_active = 1
         ORDER BY display_order ASC, id ASC'
    )->fetchAll();

    $departments  = $pdo->query(
        'SELECT id, name, display_order
         FROM departments
         WHERE is_active = 1
         ORDER BY display_order ASC, id ASC'
    )->fetchAll();

    $doctors  = $pdo->query(
        'SELECT id, department_id, name, display_order
         FROM doctors
         WHERE is_active = 1
         ORDER BY display_order ASC, id ASC'
    )->fetchAll();

    $headerRows   = $pdo->query(
        'SELECT section_key, title, subtitle
         FROM section_headers'
    )->fetchAll();

    $sectionHeaders = [];

    foreach($headerRows as $row) {
        $sectionHeaders[(string) $row['section_key']] = [
            'title' => (string) $row['title'],
            'subtitle' => (string) $row['subtitle']
        ];
    }

    sendJson([
        'success' => true,
        'data' => [
            'hero' => $hero,
            'hero_features' => $heroFeatures,
            'about' => $about,
            'about_features' => $aboutFeatures,
            'stats' => $stats,
            'section_headers' => $sectionHeaders,
            'services' => $services,
            'departments' => $departments,
            'doctors' => $doctors
        ]
    ], 200);

} catch(PDOException $e) {
    error_log('Portfolio API error: ' . $e->getMessage());
    sendJson(['success' => false, 'message' => 'Could not load portfolio data.'], 500);
}