<?php
require_once __DIR__ . '/../config/Database.php';

class AuthController {

    public function login($email, $password) {
        $db = Database::getInstance()->getConnection();

        $stmt = $db->prepare("SELECT * FROM users WHERE email = :email");
        $stmt->execute(['email' => $email]);
        $user = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($user && password_verify($password, $user['password'])) {
            //  نرجع بيانات المستخدم
            return [
                'id'   => $user['id'],
                'name' => $user['name'],
                'role' => $user['role']
            ];
        }

        return false;
    }

    public function logout() {
        session_destroy();
    }
}

