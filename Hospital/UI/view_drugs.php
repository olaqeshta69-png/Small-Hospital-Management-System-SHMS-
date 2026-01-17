<?php
require_once '../config/Database.php';
$db = Database::getInstance()->getConnection();
$drugs = $db->query("SELECT * FROM drugs")->fetchAll();
?>

<h2>Drugs List</h2>
<ul>
<?php foreach($drugs as $d): ?>
    <li><?= $d['name'] ?></li>
<?php endforeach; ?>
</ul>
