<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\Auth;
use Sae\Fage\models\database\DataQuery\UserQuery;


class LoginConnectionController extends Controller {

    private UserQuery $query;

    public function __construct()
    {
        parent::__construct();
        $this->query = new UserQuery();
    }

    public function handle(...$params): void
    {
        unset($_SESSION['errors'], $_SESSION['success'], $_SESSION['old']);

        $email = trim($_POST['email'] ?? '');
        $password = trim($_POST['password'] ?? '');

        $errors = [];

        // Récupération de l'utilisateur
        $user = $this->query->getUser($email);

        if ($user === null) {
            $errors['login_error'] = "Email ou mot de passe incorrect.";
        } elseif (!password_verify($password, $user->getPwd())) {
            $errors['login_error'] = "Email ou mot de passe incorrect.";
        }

        // Si erreurs, redirection vers login
        if (!empty($errors)) {
            $_SESSION['errors'] = $errors;
            $_SESSION['old'] = ['email' => $email];
            header("Location: /login");
            exit;
        }

        // Connexion réussie
        $_SESSION['user'] = $user;
        if (Auth::requireRole("Admin")) {
            header("Location: /dashboard");
            exit;
        }

        header("Location: /");
        exit;
    }
}