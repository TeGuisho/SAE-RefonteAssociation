<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require __DIR__.'/../vendor/autoload.php';

use Sae\Fage\Router;

$router = new Router();
session_start();

$router->init();
$router->run();