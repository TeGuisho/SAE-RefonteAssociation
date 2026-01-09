<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\data\DonationSubscriber;
use Sae\Fage\models\database\DataQuery\DonationQuery;

class DonationViewController extends Controller {

    public function handle(...$params) : void {

        if (empty($_SESSION['_csrf'])) {
            $_SESSION['_csrf'] = bin2hex(random_bytes(16));
        }

        $data = [
            'errors' => $_SESSION['errors'] ?? [],
            'email' => $_SESSION['old']['email'] ?? '',
            'amount' => $_SESSION['old']['amount'] ?? '',
            'description' => $_SESSION['old']['description'] ?? '',
            'organisationName' => $_SESSION['old']['organisationName'] ?? '',
            'success' => $_SESSION['success'] ?? '',
            '_csrf' => $_SESSION['_csrf'] ?? '',
        ];

        unset($_SESSION['old'], $_SESSION['success'], $_SESSION['errors']);
        $this->view('donation', $data);
    }


}
