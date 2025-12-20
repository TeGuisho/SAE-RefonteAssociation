<?php

class Router {
    private array $routes = [];

    public function get(string $path, string $controller) {
        $this->routes['GET'][$path] = $controller;
    }

    public function run() {
        $method = $_SERVER['REQUEST_METHOD'];
        $uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

        if (!isset($this->routes[$method][$uri])) {
            http_response_code(404);
            echo "Page Not Found";
            return;
        }

        [$controller, $action] = explode('@', $this->routes[$method][$uri]);

        $controllerFile = __DIR__ . "/controllers/$controller.php";

        if (!file_exists($controllerFile)) {
            throw new Exception("Controller not found : $controller");
        }

        require_once $controllerFile;

        $instance = new $controller();

        if (!method_exists($instance, $action)) {
            throw new Exception("Action not found : $action");
        }

        $instance->$action();
    }
}
