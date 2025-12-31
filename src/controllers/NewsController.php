<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\data\NewsletterSubscriber;
use Sae\Fage\models\database\DataQuery\NewsletterQuery;

class NewsController extends Controller {

    public function form() : void {
        $this->view('newsletter');
    }

    public function subscribe() : void {
        $email = trim($_POST['email']);
        $firstname = trim($_POST['firstname']);
        $lastname = trim($_POST['lastname']);

        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $this->view('newsletter/subscribe');
            echo "Invalid email";
            return;
        }

        $query = new NewsletterQuery();
        $sub = new NewsletterSubscriber($email, $firstname, $lastname);

        $query->subscribe($sub);

        header('Location: /');
        exit;


    }
}