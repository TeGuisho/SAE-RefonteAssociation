<?php
namespace Sae\Fage;
use Sae\Fage\models\data\JSONResponse;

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

                $controller = $route['controller'];
                $action = $route['action'];

                $result = call_user_func_array([new $controller, $action], $params);

                if ($result instanceof JSONResponse) {
                    $result->send();
                    return;
                }
            }
        }
        http_response_code(404);
        header('Content-Type: application/json');
        echo json_encode(['error' => 'No route match']);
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
