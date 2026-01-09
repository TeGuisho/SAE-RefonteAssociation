<?php
namespace Sae\Fage\controllers;

use Sae\Fage\models\Auth;

class DashboardViewController extends Controller {
    public function __construct()
    {
        parent::__construct();
    }

    public function handle(...$params): void
    {
        if (!Auth::isUserLogged()) {
            // TODO Message d'erreur
            exit;
        }
        $this->viewNoComponent('dashboard', ['user' => $_SESSION['user']] );
    }
}