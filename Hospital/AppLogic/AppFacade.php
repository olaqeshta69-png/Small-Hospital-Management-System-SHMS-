<?php
require_once __DIR__ . '/AuthController.php';
require_once __DIR__ . '/PatientController.php';
require_once __DIR__ . '/DrugController.php';
require_once __DIR__ . '/AssignmentController.php';

class AppFacade {

    public $auth;
    public $patient;
    public $drug;
    public $assign;

    public function __construct() {
        $this->auth    = new AuthController();
        $this->patient = new PatientController();
        $this->drug    = new DrugController();
        $this->assign  = new AssignmentController();
    }
}
