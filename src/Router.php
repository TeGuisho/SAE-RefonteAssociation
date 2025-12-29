<?php
namespace Sae\Fage;
use RuntimeException;

class Router {
    private array $routes = [];

    public function get(string $path, string $controller) : void {
        $this->routes['GET'][$path] = $controller;
    }

    public function run() : void  {
        $method = $_SERVER['REQUEST_METHOD'];
        $uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

        if (!isset($this->routes[$method][$uri])) {
            http_response_code(404);
            echo "Page Not Found";
            return;
        }

        $controller = $this->routes[$method][$uri];
        $instanceController = new $controller();

        if (!method_exists($instanceController, "index")) {
            throw new RuntimeException("Action not found : index");
        }

        $instanceController->index();
    }
}
