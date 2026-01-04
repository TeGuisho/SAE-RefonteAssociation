<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\Auth;
use Sae\Fage\models\data\NewsletterSubscriber;
use Sae\Fage\models\database\DataQuery\NewsletterQuery;

class NewsController extends Controller {

    public function form() : void {

        $data = [
            'errors' => $_SESSION['errors'] ?? [],
            'firstname' => $_SESSION["old"]["firstname"] ?? '',
            'lastname' => $_SESSION["old"]["lastname"] ?? '',
            'success' => $_SESSION["success"] ?? '',
        ];
        unset($_SESSION["old"], $_SESSION["success"], $_SESSION["errors"]);
        $this->view('newsletter', $data);
    }

    public function subscribe() : void {
        unset($_SESSION["old"], $_SESSION["success"], $_SESSION["error"]);


        $email = filter_var(trim($_POST['email']), FILTER_SANITIZE_EMAIL);
        $firstname = trim($_POST['firstname']);
        $lastname = trim($_POST['lastname']);

        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $error_array["email_error"] = "Cette email est invalide";
        }

        $query = new NewsletterQuery();
        $sub = new NewsletterSubscriber($email, $firstname, $lastname);

        if ($query->emailExists($email)) {
            $error_array["email_error"] = "Cette email est déjà utilisé";
        }

        if (!empty($error_array) ) {
            $_SESSION["errors"] = $error_array;
            $_SESSION["old"] = $_POST;

            header("Location: /newsletter");
            exit;
        }

        $query->subscribe($sub);

        $_SESSION["success"] = "Votre email a bien été créé";
        header("Location: /newsletter");
        exit;

    }
}