<?php

namespace Sae\Fage\controllers;
use Sae\Fage\models\Auth;
use Sae\Fage\models\database\Database;

class StaticController extends Controller {

    private Database $db;
    public function __construct() {
        parent::__construct();

        $this->db = new Database();
        $this->db->getConnection();

    }
    public function index(string $view) : void {
        $this->view($view);
    }

    public function home() : void {
        $this->view("home");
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

    public function dashboard() : void {
        //Auth::requireRole("Root");
        $this->viewNoComponent("dashboard");
    }

}
