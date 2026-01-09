<?php

namespace Sae\Fage\controllers;

class NewsletterViewController extends Controller {

    public function handle(...$params) : void {

        $data = [
            'errors' => $_SESSION['errors'] ?? [],
            'firstname' => $_SESSION["old"]["firstname"] ?? '',
            'lastname' => $_SESSION["old"]["lastname"] ?? '',
            'success' => $_SESSION["success"] ?? '',
        ];
        unset($_SESSION["old"], $_SESSION["success"], $_SESSION["errors"]);
        $this->view('newsletter', $data);
    }
}