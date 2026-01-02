<?php
namespace Sae\Fage\models\data;

class User {
    public function __construct(
        public string $email,
        public string $firstName,
        public string $lastName,
        public string $birthDate,
        public string $phone,
        public string $pwd
    ) {
    }

}