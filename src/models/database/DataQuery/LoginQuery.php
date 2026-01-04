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
            SELECT ID_BENEVOLE, EMAIL, NOM, PRENOM, DATE_NAISSANCE, TEL, PASSWORD, ID_GENRE FROM BENEVOLE WHERE EMAIL = :email");
        $stmt->execute([":email" => $email]);

        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$row) {return null;}

        $roles = $this->getRoles($row["ID_BENEVOLE"]);

        return new User(
            $row["EMAIL"],
            $row["NOM"],
            $row["PRENOM"],
            $row["DATE_NAISSANCE"],
            $row["PASSWORD"],
            $row["TEL"],
            $row["ID_GENRE"],
            $roles
        );
    }

    public function getRoles(int $id) : array {
        $stmt = $this->pdo->prepare(
            "SELECT RM.NOM_ROLE FROM BENEVOLE_ROLE BR
                    JOIN ROLE_METIER RM ON RM.ID_ROLE_METIER = BR.ID_ROLE_METIER
                    WHERE BR.ID_BENEVOLE = :userId;");
        $stmt->execute([":userId" => $id]);
        return $stmt->fetchAll(PDO::FETCH_COLUMN);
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