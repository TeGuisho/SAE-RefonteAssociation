<?php
namespace Sae\Fage\controllers;

use Sae\Fage\models\Auth;
use Sae\Fage\models\database\DataQuery\UserQuery;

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

        $query = new UserQuery();
        $gender = $query->getAllGenders();

        $data = [
            'user' => $_SESSION['user'],
            'gender'=> $gender
        ];
        $this->viewNoComponent('dashboard', $data );
    }
}