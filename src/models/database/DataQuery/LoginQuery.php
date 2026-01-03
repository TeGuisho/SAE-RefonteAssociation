<?php
namespace Sae\Fage\models\database\DataQuery;

use PDO;
use Sae\Fage\models\data\User;

class LoginQuery extends QueryObject{

    public function __construct(){
        parent::__construct();
    }

    public function getUser(string $email): ?User {
        $email = trim($email);

        $stmt = $this->pdo->prepare("
            SELECT EMAIL, NOM, PRENOM, DATE_NAISSANCE, TEL, PASSWORD, ID_GENRE FROM BENEVOLE WHERE EMAIL = :email");
        $stmt->execute([":email" => $email]);

        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$row) {return null;}

        return new User($row["EMAIL"], $row["NOM"], $row["PRENOM"], $row["DATE_NAISSANCE"], $row["PASSWORD"], $row["TEL"], $row["ID_GENRE"]);
    }

    public function getGenders() : array {
        $stmt = $this->pdo->prepare("SELECT ID_GENRE, LABEL FROM GENRE");
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function addUser(User $user) : ?User {
        $stmt = $this->pdo->prepare("CALL CREATE_NEW_USER(:email, :lastname, :firstname, :birthdate, :mdp, :phone, :gender)");
        $stmt->execute([
            ":email" =>$user->email,
            ":lastname" => $user->lastName,
            ":firstname" => $user->firstName,
            ":birthdate" => $user->birthDate,
            ":mdp" => $user->pwd,
            ":phone" => $user->phone,
            ":gender" => $user->gender
        ]);
        return $this->getUser($user->email);
    }
}