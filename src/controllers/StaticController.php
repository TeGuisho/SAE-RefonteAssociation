<?php

namespace Sae\Fage\controllers;

class StaticController extends Controller {

    public function __construct() {
        parent::__construct();
    }
    public function index() {
        $this->view('index');
    }
}
