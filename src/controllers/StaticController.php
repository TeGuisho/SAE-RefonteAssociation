<?php

namespace Sae\Fage\controllers;
use Sae\Fage\models\database\Database;

class StaticController extends Controller {

    private Database $db;
    private array $whitelist =[ 'home', 'articles', 'help', 'partners', 'faq'];
    public function __construct() {
        parent::__construct();
        $this->db = new Database();
        $this->db->getConnection();
    }

    public function handle(...$params) : void {
        // whitelist

        $view = $params['view'] ?? 'home';
        if (!in_array($view, $this->whitelist)) {
            // TODO message d'erreur
            header("HTTP/1.0 403 Forbidden");
            exit;
        }

        $this->view($view) ;

    }
}
