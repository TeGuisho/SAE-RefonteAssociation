<?php

namespace Sae\Fage\controllers;

abstract class Controller {
    public function __construct() {

    }

    protected function view (string $view, array $data = []) {
        extract($data);

        require_once __DIR__ . "/../components/head.php";
        require_once __DIR__ . "/../components/menu.php";

        require __DIR__."/../views/".$view.".php";

        require_once __DIR__ . "/../components/footer.php";
    }
}