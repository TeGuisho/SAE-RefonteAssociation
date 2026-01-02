<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\database\DataQuery\LoginQuery;

class LoginController extends Controller {

    public function __construct() {
        parent::__construct();


    }
    public function login() : void {
        $this->viewNoComponent("login");
    }

    public function connect() {

    }

    public function register() : void {

        $query = new LoginQuery();



        $this->viewNoComponent("inscription", ["gender" => $query->getGenders()]);
    }


}
