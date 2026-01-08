<?php
namespace Sae\Fage\models\data;

class User implements \JsonSerializable{
    public function __construct(
        public string $id = "",
        public string $email = "",
        public string $lastName = "",
        public string $firstName = "",
        public string $birthDate = "",
        public string $pwd = "",
        public string $phone = "",
        public string $profession ="",
        public ?Address $address = null,
        public string $gender = "",
        public array $roles = [],
        public array $diets = []
    ) {
    }

    public function hasRole(string $role): bool {
        return in_array($role, $this->roles, true);
    }

    public function getJson(): array {
        return [
            'id' => $this->id,
            'gender' => $this->gender,
            'email' => $this->email,
            'lastname' => $this->lastName,
            'firstName' => $this->firstName,
            'birthDate' => $this->birthDate,
            'phone' => $this->phone,
            'profession' => $this->profession,
            'address' => ($this->address !== null) ? $this->address->getJson() : [],
            'roles' => ($this->roles !== null) ? $this->roles : [],
            'diets' => $this->diets,
        ];
    }

    public function jsonSerialize(): array {
        return $this->getJson();
    }

}