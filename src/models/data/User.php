<?php
namespace Sae\Fage\models\data;

class User {
    public function __construct(
        public string $email,
        public string $lastName,
        public string $firstName,
        public string $birthDate,
        public string $pwd,
        public string $phone,
        public string $gender,
        public array $roles = []
    ) {
    }

    public function hasRole(string $role): bool {
        return in_array($role, $this->roles, true);
    }

}