<?php

namespace Sae\Fage\controllers;

class LoginController extends Controller {

    public function __construct() {
        parent::__construct();
    }
    public function login() : void {
        $this->viewNoComponent("login");
    }



}
