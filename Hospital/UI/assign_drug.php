<?php
session_start();
require_once '../config/Database.php';
require_once '../AppLogic/AppFacade.php';

$app = new AppFacade();
$db = Database::getInstance()->getConnection();

$patients = $db->query("SELECT * FROM patients")->fetchAll();
$drugs    = $db->query("SELECT * FROM drugs")->fetchAll();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $app->assign->assignDrug($_POST['patient'], $_POST['drug']);
    echo "Drug Assigned";
}
?>

<form method="post">
    <select name="patient">
        <?php foreach($patients as $p): ?>
            <option value="<?= $p['id'] ?>"><?= $p['name'] ?></option>
        <?php endforeach; ?>
    </select>

    <select name="drug">
        <?php foreach($drugs as $d): ?>
            <option value="<?= $d['id'] ?>"><?= $d['name'] ?></option>
        <?php endforeach; ?>
    </select>

    <button>Assign</button>
</form>
