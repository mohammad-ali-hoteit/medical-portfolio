<?php

declare(strict_types=1);

require_once __DIR__ . '/../includes/response.php';
applyCorsHeaders();

if(($_SERVER['REQUEST_METHOD'] ?? '') !== "POST") {
    sendJson([
        'success' => false,
        'message' => 'Method not allowed'
    ], 405);
}

require_once __DIR__ . '/../config/database.php';

$input = readJsonBody();

$patientName = trim((string) ($input['patient_name'] ?? ''));
$patientEmail = strtolower(trim((string) ($input['patient_email'] ?? '')));
$patientPhone = trim((string) ($input['patient_phone'] ?? ''));
$appointmentDateInput = trim((string) ($input['appointment_date'] ?? ''));
$departmentId = (int) ($input['department_id'] ?? 0);
$doctorId = (int) ($input['doctor_id'] ?? 0);
$message = trim((string) ($input['message'] ?? ''));

$errors = [];
$formattedDate = '';

$strLen = static fn(string $value): int => function_exists('mb_strlen') ? mb_strlen($value) : strlen($value);

if ($patientName === '') {
    $errors[] = 'Name is required.';
} elseif ($strLen($patientName) > 120) {
    $errors[] = 'Name must be 120 characters or less.';
}

if ($patientEmail === '') {
    $errors[] = 'Email is required.';
} elseif ($strLen($patientEmail) > 150) {
    $errors[] = 'Email must be 150 characters or less.';
} elseif (filter_var($patientEmail, FILTER_VALIDATE_EMAIL) === false) {
    $errors[] = 'Please enter a valid email address.';
}

if ($patientPhone === '') {
    $errors[] = 'Phone number is required';
} elseif ($strLen($patientPhone) > 40) {
    $errors[] = 'Phone number must be 40 characters or less.';
}

if ($appointmentDateInput === '') {
    $errors[] = 'Appointment date and time is required.';
} else {
    $dt = DateTime::createFromFormat('Y-m-d\TH:i', $appointmentDateInput);
    if ($dt === false || $dt->format('Y-m-d\TH:i') !== $appointmentDateInput) {
        $errors[] = 'Please choose a valid appointment date and time.';
    } else {
        $formattedDate = $dt->format('Y-m-d H:i:s');
    }
}

if ($departmentId <= 0) {
    $errors[] = 'Please select a department.';
}

if ($doctorId <= 0) {
    $errors[] = 'Please select a doctor.';
}

if ($strLen($message) > 1000) {
    $errors[] = 'Message must be 1000 characters or less.';
}



if (!empty($errors)) {
    sendJson([
        'success' => false,
        'message' => 'Please fix the highlighted errors.',
        'errors' => $errors
    ], 422);
}

try {
    $stmt = $pdo->prepare(
        'SELECT COUNT(*) FROM departments WHERE id = ? AND is_active = 1'
    );
    $stmt->execute([$departmentId]);

    if ((int) $stmt->fetchColumn() === 0) {
        sendJson([
            'success' => false,
            'message' => 'Selected department is not available'
        ], 422);
    }

    $stmt = $pdo->prepare(
        'SELECT COUNT(*) FROM doctors WHERE id = ? AND department_id = ? AND is_active = 1'
    );
    $stmt->execute([$doctorId, $departmentId]);

    if ((int) $stmt->fetchColumn() === 0) {
        sendJson([
            'success' => false,
            'message' => 'Selected doctor does not belong to this department'
        ], 422);
    }

    $messageOrNull = $message === '' ? null : $message;
    $stmt = $pdo->prepare(
        'INSERT INTO appointments (
            department_id,
            doctor_id,
            patient_name,
            patient_email,
            patient_phone,
            appointment_date,
            message
        ) VALUES (?, ?, ?, ?, ?, ?, ?)'
    );
    $stmt->execute([
        $departmentId,
        $doctorId,
        $patientName,
        $patientEmail,
        $patientPhone,
        $formattedDate,
        $messageOrNull
    ]);

    sendJson([
        'success' => true,
        'message' => 'Your appointment request has been sent successfully. Thank you!',
        'id' => (int) $pdo->lastInsertId(),
    ], 201);

}catch (PDOException $e) {
    error_log('Appointment API error: ' . $e->getMessage());
    sendJson([
        'success' => false,
        'message' => 'Could not save your appointment right now.'
    ], 500);
}