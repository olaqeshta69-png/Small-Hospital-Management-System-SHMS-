<?php
require_once __DIR__ . '/../config/Database.php';

class PatientController {

    public function addPatient($data) {

        $db = Database::getInstance()->getConnection();

        //  إضافة المستخدم (User)
        $stmtUser = $db->prepare(
            "INSERT INTO users (name, email, password, role)
             VALUES (:name, :email, :password, 'patient')"
        );

        //  هذا هو المكان الصحيح للكود اللي سألت عنه
        $stmtUser->execute([
            'name'     => $data['name'],
            'email'    => $data['email'],
            'password' => $data['password']
        ]);

        $userId = $db->lastInsertId();

        // 2️⃣ إضافة المريض (Patient)
        $stmtPatient = $db->prepare(
            "INSERT INTO patients (name, age, gender, email, phoneNumber, doctor_id, user_id)
             VALUES (:name, :age, :gender, :email, :phone, :doctor_id, :user_id)"
        );

        $stmtPatient->execute([
            'name'      => $data['name'],
            'age'       => $data['age'],
            'gender'    => $data['gender'],
            'email'     => $data['email'],
            'phone'     => $data['phone'],
            'doctor_id' => $data['doctor_id'],
            'user_id'   => $userId
        ]);
    }
}

