<?php
session_start();

// تأكد المستخدم مسجل دخول
if (!isset($_SESSION['user_role']) || $_SESSION['user_role'] !== 'doctor') {
    header("Location: login.php");
    exit;}

// تأكد أنه Doctor فقط
if ($_SESSION['user_role'] !== 'doctor') {
    header("Location: dashboard.php");
    exit();
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Doctor Dashboard</title>
</head>
<body>

<h2>Welcome Dr. <?php echo $_SESSION['user_name']; ?></h2>

<ul>
    <li><a href="add_patient.php">Add Patient</a></li>
    <li><a href="assign_drug.php">Assign Drug</a></li>
    <li><a href="view_patients.php">View Patients</a></li>
    <li><a href="../logout.php">Logout</a></li>
</ul>

</body>
</html>
