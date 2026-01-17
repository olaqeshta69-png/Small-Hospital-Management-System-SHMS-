<?php
session_start();

if (!isset($_SESSION['user_role'])) {
    header("Location: login.php");
    exit();
}

switch ($_SESSION['user_role']) {
    case 'doctor':
        header("Location: doctor_dashboard.php");
        exit();
    case 'pharmacist':
        header("Location: pharmacist_dashboard.php");
        exit();
    case 'patient':
        header("Location: patient_dashboard.php");
        exit();
    default:
        session_destroy();
        header("Location: login.php");
        exit();
}
