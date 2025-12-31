<?php
namespace Sae\Fage;
use RuntimeException;

class Router {
    private array $routes = [];

    public function get(string $path, string $controller, string $view) : void {
        $this->routes['GET'][$path] = [
          'controller' => $controller, 'view' => $view
        ];
    }

    public function post(string $path, string $controller, string $action): void {
        $this->routes['POST'][$path] = ['controller' => $controller, 'view' => $action];
    }

    public function run() : void  {
        $method = $_SERVER['REQUEST_METHOD'];
        $uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

        if (!isset($this->routes[$method][$uri])) {
            http_response_code(404);
            echo "Page Not Found";
            return;
        }

        $routes = $this->routes[$method][$uri];

        $controller = $routes['controller'];
        $action = $routes['view'];

        $instanceController = new $controller();

        if (!method_exists($instanceController, $action)) {
            //TODO
            // Mise en place d'une page d'erreur 404;

            http_response_code(404);

            throw new RuntimeException("Action not found : $action");
        }

        $instanceController->$action();
    }
}
