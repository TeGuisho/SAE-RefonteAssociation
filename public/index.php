<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require __DIR__.'/../vendor/autoload.php';
use Sae\Fage\Router;
use Sae\Fage\controllers\StaticController;

$router = new Router();

try {
    $router->get('/', StaticController::class, 'home');
    $router->get('/newsletter', StaticController::class, 'newsletter');
    $router->get('/news', StaticController::class, 'news');
    $router->get('/search', StaticController::class, 'search');
    $router->get('/help', StaticController::class, 'help');
    $router->get('/partners', StaticController::class, 'partners');
    $router->get('/faq', StaticController::class, 'faq');

    // Nécessité d'avoir un controlleur qui a un accès à la base de données.
    // DON
    // ArticleSSS

//    $router->get('/pages/example', StaticController::class, "" ); // pages/{page_id}
} catch (Exception $e) {
    echo "Page Not Found";
}

$router->run();