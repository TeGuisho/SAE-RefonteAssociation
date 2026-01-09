<?php

namespace Sae\Fage\controllers;

abstract class Controller implements IController{
    public function __construct() {}

    protected function view (string $view, array $data = []) : void {
        var_dump($_SESSION['user']);
        extract($data);

        require_once __DIR__ . "/../components/head.php";
        require_once __DIR__ . "/../components/menu.php";

        require __DIR__."/../views/".$view.".php";

        require_once __DIR__ . "/../components/footer.php";
    }

    protected function viewNoComponent(string $view, array $data = []) : void {
        var_dump($data);
        extract($data);
        require_once __DIR__ . "/../components/head.php";

        require __DIR__."/../views/".$view.".php";
    }
}