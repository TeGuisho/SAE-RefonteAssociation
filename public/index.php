<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require __DIR__.'/../vendor/autoload.php';
use Sae\Fage\Router;
use Sae\Fage\controllers\NewsController;
use Sae\Fage\controllers\HomeController;
use Sae\Fage\controllers\ArticleRechercheController;
use Sae\Fage\controllers\PageController;

require_once __DIR__.'/../src/Router.php';

$router = new Router();

try {
    $router->get('/', HomeController::class);
    $router->get('/newsletter', NewsController::class);
    $router->get('/news', NewsController::class);
    $router->get('/articles', ArticleRechercheController::class);
    $router->get('/pages/example', PageController::class ); // pages/{page_id}
} catch (Exception $e) {
    echo "Page Not Found";
}

$router->run();