<?php
namespace Sae\Fage\models\data;

class User implements \JsonSerializable{

    public function __construct(
        private string $id = "",
        private string $email = "",
        private string $lastName = "",
        private string $firstName = "",
        private string $birthDate = "",
        private string $pwd = "",
        private string $phone = "",
        private string $profession ="",
        private ?Address $address = null,
        private string $gender = "",
        private array $roles = [],
        private array $diets = []
    ) {
    }

    public function getId() : string {
        return $this->id;
    }

    public function getEmail() : string {
        return $this->email;
    }
    public function getLastName() : string {
        return $this->lastName;
    }
    public function getFirstName() : string {
        return $this->firstName;
    }
    public function getBirthDate() : string {
        return $this->birthDate;
    }
    public function getPwd() : string {
        return $this->pwd;
    }
    public function getPhone() : string {
        return $this->phone;
    }

    public function getProfession() : string {
        return $this->profession;
    }

    public function getAddress() : ?Address {
        return $this->address;
    }

    public function getGender() : string {
        return $this->gender;
    }
    public function getRoles() : array {
        return $this->roles;
    }

    public function getHash() : string {
        return $this->pwd;
    }

    public function hasRole(string $role): bool {
        return in_array(strtolower($role), array_map('strtolower', $this->roles), true);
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