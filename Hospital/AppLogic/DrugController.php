<?php
require_once __DIR__ . '/../config/Database.php';

class DrugController {

    public function addDrug($name, $description) {
        $db = Database::getInstance()->getConnection();
        $stmt = $db->prepare(
            "INSERT INTO drugs (name, description) VALUES (:n,:d)"
        );
        $stmt->execute(['n'=>$name,'d'=>$description]);
    }

    public function getAllDrugs() {
        $db = Database::getInstance()->getConnection();
        return $db->query("SELECT * FROM drugs")->fetchAll();
    }
}
