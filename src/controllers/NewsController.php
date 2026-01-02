<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\data\NewsletterSubscriber;
use Sae\Fage\models\database\DataQuery\NewsletterQuery;

class NewsController extends Controller {

    public function form() : void {
        $this->view('newsletter');
    }

    public function subscribe() : void {
        $email = filter_var(trim($_POST['email']), FILTER_SANITIZE_EMAIL);
        $firstname = trim($_POST['firstname']);
        $lastname = trim($_POST['lastname']);

        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $this->view('newsletter', ['error' => "Cette email est invalide.",
                'firstname' => $firstname,
                'lastname' => $lastname
            ]);

            return;
        }

        $query = new NewsletterQuery();
        $sub = new NewsletterSubscriber($email, $firstname, $lastname);

        if ($query->emailExists($email)) {
            $this->view('newsletter', [
                'error' => "Cette email est déjà utilisé.",
                'firstname' => $firstname,
                'lastname' => $lastname
            ]);
            return;
        }

        $query->subscribe($sub);

        header("Location: /newsletter");
        $this->view('newsletter', ["success" => "Votre mail a bi"]);
        exit;


    }
}