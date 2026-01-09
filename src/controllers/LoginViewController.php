<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\database\DataQuery\UserQuery;

class LoginViewController extends Controller {

    private UserQuery $query;
    public function __construct()
    {
        parent::__construct();
        $this->query = new UserQuery();
    }

    public function handle(...$params) : void
        {
        $data = [
            "errors" => $_SESSION["errors"] ?? [],
            "gender" => $this->query->getAllGenders(),
            "success" => $_SESSION["success"] ?? '',
            "user"=> $_SESSION["user"] ?? '',
        ];

        $this->viewNoComponent("login", $data);
    }
}