<?php

ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require_once __DIR__.'/../src/Router.php';

$router = new Router();

$router->get('/','HomeController@index' );
$router->get('/newsletter.php', 'NewsController@index');

$router->run();