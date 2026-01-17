<?php
session_start();
require_once '../AppLogic/AppFacade.php';
$app = new AppFacade();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $app->drug->addDrug($_POST['name'], $_POST['description']);
    echo "Drug Added";
}
?>

<form method="post">
    <input name="name" placeholder="Drug Name">
    <input name="description" placeholder="Description">
    <button>Add Drug</button>
</form>
