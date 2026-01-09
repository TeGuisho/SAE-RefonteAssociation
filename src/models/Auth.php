<?php
namespace Sae\Fage\models;
use Sae\Fage\models\data\User;

class Auth {

    public static function isUserLogged() : bool {
        return isset($_SESSION['user']);
    }

    public static function getUser() : ?User {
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
        return array_any(self::getUser()->getRoles(), fn($userRole) => in_array($userRole, $roles, true));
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
