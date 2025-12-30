<?php

namespace Sae\Fage\controllers;

class HomeController extends Controller {

    public function __construct() {
        parent::__construct();
    }

    public function index() {
        $this->view('home');
    }
}