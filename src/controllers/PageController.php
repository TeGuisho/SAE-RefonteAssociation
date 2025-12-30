<?php

namespace Sae\Fage\controllers;
class PageController extends Controller {

    public function __construct() {
        parent::__construct();
    }

    public function index () {
        $this->view('pages/example');
    }
}