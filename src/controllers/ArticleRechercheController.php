<?php

namespace Sae\Fage\controllers;
class ArticleRechercheController extends Controller {

    public function __construct() {
        parent::__construct();
    }
    public function index() {
        $this->view('articles');
    }
}
