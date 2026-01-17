<?php
require_once __DIR__ . '/../config/Database.php';

class AssignmentController {

    public function assignDrug($patientId, $drugId) {
        $db = Database::getInstance()->getConnection();
        $stmt = $db->prepare(
            "INSERT INTO patientdrug (pat_id, drug_id)
             VALUES (:p,:d)"
        );
        $stmt->execute(['p'=>$patientId,'d'=>$drugId]);
    }
}
