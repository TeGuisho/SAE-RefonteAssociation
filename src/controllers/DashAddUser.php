<?php

namespace Sae\Fage\controllers;

use Sae\Fage\controllers\Controller;
use Sae\Fage\models\data\Address;
use Sae\Fage\models\data\User;
use Sae\Fage\models\database\DataQuery\UserQuery;

class DashAddUser extends Controller
{
    private UserQuery $userQuery;
    public function __construct()
    {
        parent::__construct();
        $this->userQuery = new UserQuery();
    }

    public function handle(...$params): void
    {
        if (count($params) !== 0) {
            return;
        }
        $civilite = $_POST["civilite"];
        $firstname = $_POST["firstname"];
        $lastname = $_POST["lastname"];
        $email = $_POST["email"];
        $tel = $_POST["tel"];
        $birthday = $_POST["date_naissance"];
        $pwd = $_POST["password"];
        $adresse = $_POST["adresse"];
        $ville = $_POST["ville"];
        $pays = $_POST["pays"];
        $profession = $_POST["profession"];
        $role = $_POST["role"];
        $diet = $_POST["regime_alimentaire"];

        $user = new User(
            id: 0,
            email: $email,
            lastName: $lastname,
            firstName: $firstname,
            birthDate: $birthday,
            pwd: password_hash($pwd, PASSWORD_DEFAULT),
            phone: $tel,
            profession: $profession,
            address: new Address(street: $adresse, city: $ville, postal_code: '00000', country:  $pays ),
            gender: $civilite,

        );

        $this->userQuery->addUser($user);
        header('Location: /dashboard');
        exit;

    }
}