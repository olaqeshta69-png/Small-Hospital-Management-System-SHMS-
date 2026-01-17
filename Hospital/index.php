<?php
session_start();

if (isset($_SESSION['user_role'])) {
    switch ($_SESSION['user_role']) {
        case 'doctor':
            header("Location: UI/doctor_dashboard.php");
            exit();

        case 'pharmacist':
            header("Location: UI/pharmacist_dashboard.php");
            exit();

        case 'patient':
            header("Location: UI/patient_dashboard.php");
            exit();

        default:
            header("Location: UI/login.php");
            exit();
    }
} else {
    header("Location: UI/login.php");
    exit();
}
