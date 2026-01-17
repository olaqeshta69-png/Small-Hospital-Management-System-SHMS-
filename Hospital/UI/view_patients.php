<?php
session_start();
require_once '../config/Database.php';

if (!isset($_SESSION['user_id']) || $_SESSION['user_role'] !== 'doctor') {
    header("Location: login.php");
    exit;
}

$db = Database::getInstance()->getConnection();

$stmt = $db->prepare(
    "SELECT * FROM patients WHERE doctor_id = :doctor_id"
);
$stmt->execute([
    'doctor_id' => $_SESSION['user_id']
]);

$patients = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>
<!DOCTYPE html>
<html>
<body>
<h2>My Patients</h2>

<?php if (empty($patients)): ?>
    <p>No patients found</p>
<?php else: ?>
    <ul>
        <?php foreach ($patients as $p): ?>
            <li><?= htmlspecialchars($p['name']) ?></li>
        <?php endforeach; ?>
    </ul>
<?php endif; ?>

</body>
</html>
