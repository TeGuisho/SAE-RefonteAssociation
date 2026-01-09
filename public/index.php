<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require __DIR__.'/../vendor/autoload.php';

use Sae\Fage\Router;
use Sae\Fage\controllers\{
    LoginController,
    NewsletterViewController,
    NewsletterSubscribeController
};
// Static
use Sae\Fage\controllers\StaticController;
// Dynamic
use Sae\Fage\controllers\NewsController;
use \Sae\Fage\controllers\PageController;
// Exception
use Sae\Fage\models\exception\UserAlreadyExist;

$router = new Router();
session_start();

try {

    $router->get('/', StaticController::class, 'home');
    $router->get('/search', StaticController::class, 'search');
    $router->get('/help', StaticController::class, 'help');
    $router->get('/partners', StaticController::class, 'partners');
    $router->get('/faq', StaticController::class, 'faq');

    //TEMP
    $router->get('/dashboard', StaticController::class, 'dashboard');

    // Nécessité d'avoir un contrôleur qui a un accès à la base de données.
    $router->get('/newsletter', NewsletterViewController::class, 'form'); // Abonnement à la newsletter
    $router->post('/newsletter/subscribe', NewsletterSubscribeController::class, 'subscribe');

    $router->get('/donation', \Sae\Fage\controllers\DonationController::class, 'form');
    $router->post('/donation/submit', \Sae\Fage\controllers\DonationController::class, 'submit');

    $router->get('/login', LoginController::class, 'login');
    $router->post('/login/callback', LoginController::class, 'connect');

    $router->get('/inscription', LoginController::class, 'register');
    $router->post('/inscription/callback', LoginController::class, 'createUser');
    $router->get('/api/users', \Sae\Fage\controllers\GetUsersController::class, 'handle');

    $router->get('/pages/{pageId}', PageController::class, 'show'); // Il y a plusieurs 2 paramètres à cette méthode

    // DON
    // ArticleSSS
    // Envoie de JSON


} catch (UserAlreadyExist $e ) {
    // Page d'erreur pour le duplicat d'un utilisateur
} catch (Exception $e) {
    echo "Page Not Found".$e->getMessage();
    var_dump($_SESSION["user"] ?? null);
}

$router->run();