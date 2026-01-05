<?php
namespace Sae\Fage;
use RuntimeException;

class Router {
    private array $routes = [];

    public function get(string $path, string $controller, string $action) : void {
        $this->routes['GET'][] = [
            'path' => $path,
            'controller' => $controller,
            'action' => $action
        ];
    }

    public function post(string $path, string $controller, string $action): void {
        $this->routes['POST'][] = [
            'path' => $path,
            'controller' => $controller,
            'action' => $action
        ];
    }

    public function run() : void  {
        $method = $_SERVER['REQUEST_METHOD'];
        $uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

        foreach($this->routes[$method] ?? [] as $route) {

            $pattern = $this->convertToRegex($route['path']);

            if(preg_match($pattern, $uri, $matches)) {
                $params = array_filter($matches, fn($key) => is_string($key), ARRAY_FILTER_USE_KEY);
                var_dump($params);

                $controller = $route['controller'];
                $action = $route['action'];

                call_user_func_array([new $controller, $action], $params);
                var_dump($params);
            }

        }
//        if (!isset($this->routes[$method][$uri])) {
//            http_response_code(404);
//            echo "Page Not Found";
//            return;
//        }
//
//        $routes = $this->routes[$method][$uri];
//
//        $controller = $routes['controller'];
//        $action = $routes['view'];
//
//        $instanceController = new $controller();
//
//        if (!method_exists($instanceController, $action)) {
//            //TODO
//            // Mise en place d'une page d'erreur 404;
//
//            http_response_code(404);
//
//            throw new RuntimeException("Action not found : $action");
//        }
//
//        $instanceController->$action();

        http_response_code(404);
        echo "Page not found";
    }

    public function convertToRegex(string $path) : string {
        $regex = preg_replace(
            '#\{(\w+)}#',
            '(?P<$1>[^/]+)',
            $path
        );

        return '#^' . $regex . '$#';
    }
}
