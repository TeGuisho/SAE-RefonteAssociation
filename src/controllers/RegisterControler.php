<?php

namespace Sae\Fage\controllers;
use Sae\Fage\models\data\User;
use Sae\Fage\models\database\DataQuery\UserQuery;

class RegisterControler extends Controller
{
    private UserQuery $query;
    public function __construct()
    {
        parent::__construct();
        $this->query = new UserQuery();
    }


    public function handle(...$params) : void
    {
        $email = filter_var(trim($_POST['email'] ?? ''), FILTER_SANITIZE_EMAIL);
        $firstname = trim($_POST['firstname'] ?? '');
        $lastname = trim($_POST['lastname'] ?? '');
        $birthday = $_POST['birthday'] ?? '';
        $gender = $_POST['gender'] ?? '';
        $phone = preg_replace("/[^0-9]/", "", $_POST['phone'] ?? '');
        $password = trim($_POST['password'] ?? '');
        $confirmPass = trim($_POST['confirm-password'] ?? '');

        $errors = [];

        // Vérifications
        if ($this->query->getUser($email) !== null) {
            $errors['user_error'] = "Cet utilisateur existe déjà.";
        }

        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors['email_error'] = "Email invalide.";
        }

        if (strlen($phone) !== 10) {
            $errors['phone_error'] = "Numéro de téléphone incorrect.";
        }

        if (strtotime($birthday) > time()) {
            $errors['birthday_error'] = "Date de naissance invalide.";
        }

        if (strlen($password) < 10) {
            $errors['password_error'] = "Mot de passe trop court (10 caractères minimum).";
        } elseif ($password !== $confirmPass) {
            $errors['password_error'] = "Les mots de passe ne correspondent pas.";
        }

        if (!empty($errors)) {
            $_SESSION['errors'] = $errors;
            $_SESSION['old'] = $_POST;
            header("Location: /inscription");
            exit;
        }

        // Hash sécurisé du mot de passe
        $hash = password_hash($password, PASSWORD_DEFAULT);

        // Récupération des rôles de l'utilisateur

        // Création de l'objet User
        $user = new User(
            "0",
            $email,
            $lastname,
            $firstname,
            $birthday,
            $hash,
            $phone,
            "",
            null,
            $gender
        );

        // Insertion en base
        $this->query->addUser($user);

        // Succès OU Redirection vers le dashboard directement
        $_SESSION['success'] = "Votre compte a été créé avec succès.";
        header("Location: /inscription");
        exit;
    }
}