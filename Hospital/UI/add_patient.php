<?php
session_start();
if (!isset($_SESSION['user_role']) || $_SESSION['user_role'] !== 'doctor') {
    header("Location: login.php");
    exit;
}
require_once '../AppLogic/AppFacade.php';

$app = new AppFacade();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $data = [
        'name' => $_POST['name'],
        'email' => $_POST['email'],
        'password' => password_hash("1234", PASSWORD_DEFAULT),
        'age' => $_POST['age'],
        'gender' => $_POST['gender'],
        'phone' => $_POST['phone'],
        'doctor_id' => $_SESSION['user_id']

    ];
    $app->patient->addPatient($data);
    echo "Patient Added";
}
?>

<form method="post">
    <input name="name" placeholder="Name">
    <input name="email" placeholder="Email">
    <input name="age" placeholder="Age">
    <input name="gender" placeholder="Gender">
    <input name="phone" placeholder="Phone">
    <button>Add</button>
</form>
