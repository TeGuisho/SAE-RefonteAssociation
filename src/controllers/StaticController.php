<?php

namespace Sae\Fage\controllers;

class StaticController extends Controller {

    public function __construct() {
        parent::__construct();
    }
    public function index(string $view) : void {
        $this->view($view);
    }

    public function home() : void {
        $this->view("home");
    }

    public function newsletter() : void {
        $this->view('newsletter');
    }

    public function search() : void {
        $this->view("articles");
    }

    public function help() : void {
        $this->view("help");
    }

    public function partners() : void {
        $this->view("partners");
    }

    public function faq() : void {
        $this->view("faq");
    }

}
