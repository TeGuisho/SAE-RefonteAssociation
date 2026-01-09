<?php
namespace Sae\Fage;
use Sae\Fage\models\data\JSONResponse;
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

    GetUsersController,
    GetMissionsController,
    DashAddMission,
    DashAddUser
};

// Exception
use Sae\Fage\models\exception\UserAlreadyExist;

class Router {
    private array $routes = [];

    private function get(string $path, string $controller) : void {
        $this->routes['GET'][] = [
            'path' => $path,
            'controller' => $controller,
        ];
    }

    private function post(string $path, string $controller): void {
        $this->routes['POST'][] = [
            'path' => $path,
            'controller' => $controller,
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

                $result = call_user_func_array([new $controller, 'handle'], $params);

                if ($result instanceof JSONResponse) {
                    $result->send();
                    return;
                }
            }
        }
    }

    private function convertToRegex(string $path) : string {
        $regex = preg_replace(
            '#\{(\w+)}#',
            '(?P<$1>[^/]+)',
            $path
        );

        return '#^' . $regex . '$#';
    }

    public function init() : void {
        try {

            $this->get('/dashboard', DashboardViewController::class);
            $this->post('/dashboard/add-missions',DashAddMission::class);
            $this->post('/dashboard/add-user', DashAddUser::class);

            // Nécessité d'avoir un contrôleur qui a un accès à la base de données.
            $this->get('/newsletter', NewsletterViewController::class); // Abonnement à la newsletter
            $this->post('/newsletter/subscribe', NewsletterSubscribeController::class);

            $this->get('/donation', DonationViewController::class);
            $this->post('/donation/submit', DonationController::class);

            $this->get('/login', LoginViewController::class);
            $this->post('/login/callback', LoginConnectionController::class);

            $this->get('/inscription', RegisterViewController::class);
            $this->post('/inscription/callback', RegisterControler::class);

            $this->get('/api/users', GetUsersController::class);
            $this->get('/api/missions', GetMissionsController::class);

            $this->get('/pages/{pageId}', PageController::class); // Il y a plusieurs 2 paramètres à cette méthode
            $this->get('/', StaticController::class);
            $this->get('/{view}', StaticController::class);


        } catch (UserAlreadyExist $e ) {
            // Page d'erreur pour le duplicat d'un utilisateur
        } catch (Exception $e) {
            echo "Page Not Found".$e->getMessage();
            var_dump($_SESSION["user"] ?? null);
        }
    }
}
