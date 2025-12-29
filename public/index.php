<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require __DIR__.'/../vendor/autoload.php';
use Sae\Fage\Router;
use Sae\Fage\controllers\NewsController;
use Sae\Fage\controllers\HomeController;

require_once __DIR__.'/../src/Router.php';


$router = new Router();

$router->get('/', HomeController::class);
$router->get('/newsletter.php', NewsController::class );

$router->run();