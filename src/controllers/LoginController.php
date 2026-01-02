<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\data\User;
use Sae\Fage\models\database\DataQuery\LoginQuery;

class LoginController extends Controller {

    private LoginQuery $query;

    public function __construct() {
        parent::__construct();
        $this->query = new LoginQuery();

    }
    public function login() : void {
        $this->viewNoComponent("login");
    }

    public function connect() {

    }

    public function register() : void {
        $data = [
            "errors" => $_SESSION["errors"] ?? [],
            "gender" => $this->query->getGenders(),
            "success" => $_SESSION["success"] ?? '',
        ];

        unset($_SESSION["errors"], $_SESSION["success"], $_SESSION["old"]);

        $this->viewNoComponent("inscription", $data);
    }

    public function createUser() : void {


        $phone = trim($_POST["phone"]);
        $email = filter_var(trim($_POST["email"]), FILTER_SANITIZE_EMAIL);
        $lastname = $_POST["lastname"];
        $firstname = $_POST["firstname"];
        $birthday = $_POST["birthday"];
        $gender = $_POST["gender"];
        $password = trim($_POST["password"]);
        $confirmPass = trim($_POST["confirm-password"]);

        $error_array = [];

        // Clean phone number
        $cleanPhone = preg_replace("/[^0-9]/", "", $phone);
        if (strlen($cleanPhone) !== 10) {
            $error_array["phone_error"] ="Le numéro de téléphone est incorrect";
        }

        // Filter Email
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $error_array["email_error"] = "Cette email est invalide.";
        }

        // Filter Date
        if (strtotime($birthday) > time()) {
            $this->viewNoComponent('newsletter', ['error_birth' => "Cette date est invalide",
                "gender" => $this->query->getGenders(),
                'firstname' => $firstname,
                'lastname' => $lastname
            ]);

            $error_array["birthday_error"] = "Cette date est invalide.";
        }

        // Filter Password
        if (strlen($password) < 10) {
            $error = "Le mot de passe est trop court";

        } elseif ($password !== $confirmPass) {
            $error = "Les mots de passe ne correspondent pas";
        }

        if (isset($error)) {
            $error_array["password_error"] = $error;
        }

        if (!empty($error_array) && count($error_array) > 0) {
            header("Location: /inscription");
            $_SESSION["old"] = $_POST;
            $_SESSION["errors"] = $error_array;
            header("Location: /inscription");
            exit;
        }

        $hash = password_hash($password, PASSWORD_DEFAULT);
        $user = new User($email, $lastname, $firstname, $birthday, $hash, $cleanPhone, $gender);

        $this->query->addUser($user);

        header("Location: /inscription");
        exit;

    }


}
