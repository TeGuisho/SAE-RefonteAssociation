<?php

require_once __DIR__."/Controller.php";

class HomeController extends Controller {

    public function __construct() {

    }

    public function index() {
        
        $this->view('home');
    }
}