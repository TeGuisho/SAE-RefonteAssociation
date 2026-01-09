<?php
namespace Sae\Fage\models;
use Sae\Fage\models\data\User;
use Sae\Fage\models\database\DataQuery\UserQuery;

class Auth {


    public static function isUserLogged() : bool {
        return isset($_SESSION['user']);
    }

    public static function getUser() : ?User {
        $userQuery = new UserQuery();
        if (!self::isUserLogged()) {
            return null;
        }

        $_SESSION['user'] = $userQuery->getUser($_SESSION['user']->getEmail());
        return $_SESSION['user'] ?? null;
    }

    public static function hasRole(string $role) : bool {
        return self::isUserLogged() && self::getUser()->hasRole($role);
    }

    public static function hasAnyRole(array $roles): bool
    {
        if (!self::isUserLogged()) {
            return false;
        }

        $userRoles = self::getUser()->getRoles(); // déjà en minuscules
        $roles = array_map('strtolower', $roles);  // normalisation aussi

        return count(array_intersect($userRoles, $roles)) > 0;
    }

    public static function requireRole(string $role) : bool {
        if (!self::hasRole($role)) {
            header('location: /forbidden');

            // TODO Mettre en place une page d'erreur ou un throw
            return false;
        }
        return true;
    }
}
