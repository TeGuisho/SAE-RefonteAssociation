<?php
namespace Sae\Fage\controllers;

class NewsController extends Controller {

    public function __construct() {
        parent::__construct();
    }

    public function index() {
        $this->view('newsletter');
    }
}