<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require __DIR__.'/../vendor/autoload.php';

use Sae\Fage\Router;
use Sae\Fage\controllers\{
    NewsletterViewController,
    NewsletterSubscribeController,
    PageController,
    StaticController,

    LoginViewController,
    RegisterViewController,
    RegisterControler,
    LoginConnectionController,

    DonationViewController,
    DonationController,

    DashboardViewController,

    GetUsersController
};

// Exception
use Sae\Fage\models\exception\UserAlreadyExist;

$router = new Router();
session_start();

try {

    $router->get('/dashboard', DashboardViewController::class);
    // Nécessité d'avoir un contrôleur qui a un accès à la base de données.
    $router->get('/newsletter', NewsletterViewController::class); // Abonnement à la newsletter
    $router->post('/newsletter/subscribe', NewsletterSubscribeController::class);

    $router->get('/donation', DonationViewController::class);
    $router->post('/donation/submit', DonationController::class);

    $router->get('/login', LoginViewController::class);
    $router->post('/login/callback', LoginConnectionController::class);

    $router->get('/inscription', RegisterViewController::class);
    $router->post('/inscription/callback', RegisterControler::class);



    $router->get('/api/users', GetUsersController::class);

    $router->get('/pages/{pageId}', PageController::class); // Il y a plusieurs 2 paramètres à cette méthode

    $router->get('/', StaticController::class);
    $router->get('/{view}', StaticController::class);


} catch (UserAlreadyExist $e ) {
    // Page d'erreur pour le duplicat d'un utilisateur
} catch (Exception $e) {
    echo "Page Not Found".$e->getMessage();
    var_dump($_SESSION["user"] ?? null);
}

$router->run();