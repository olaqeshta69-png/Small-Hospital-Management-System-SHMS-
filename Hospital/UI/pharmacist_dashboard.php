<?php
session_start();

// تأكد المستخدم مسجل دخول
if (!isset($_SESSION['user_role'])) {
    header("Location: login.php");
    exit();
}

// تأكد أنه Pharmacist فقط
if (!isset($_SESSION['user_role']) || $_SESSION['user_role'] !== 'pharmacist') {
    header("Location: login.php");
    exit;
}

?>

<!DOCTYPE html>
<html>
<head>
    <title>Pharmacist Dashboard</title>
</head>
<body>

<h2>Welcome <?php echo $_SESSION['user_name']; ?></h2>

<ul>
    <li><a href="add_drug.php">Add Drug</a></li>
    <li><a href="view_drugs.php">View Drugs</a></li>
    <li><a href="../logout.php">Logout</a></li>
</ul>

</body>
</html>
