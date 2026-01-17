<?php
session_start();

// تأكد المستخدم مسجل دخول
if (!isset($_SESSION['user_role'])) {
    header("Location: login.php");
    exit();
}

// تأكد أنه Patient فقط
if (!isset($_SESSION['user_role']) || $_SESSION['user_role'] !== 'patient') {
    header("Location: login.php");
    exit;
}

?>

<!DOCTYPE html>
<html>
<head>
    <title>Patient Dashboard</title>
</head>
<body>

<h2>Welcome <?php echo $_SESSION['user_name']; ?></h2>

<ul>
    <li><a href="view_drugs.php">View My Prescribed Drugs</a></li>
    <li><a href="../logout.php">Logout</a></li>
</ul>

</body>
</html>
