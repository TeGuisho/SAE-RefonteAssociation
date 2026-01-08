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
            SELECT VOL_ID, VOL_EMAIL, VOL_LAST_NAME, VOL_FIRST_NAME, VOL_DATE_OF_BIRTH, VOL_PHONE, VOL_PASSWORD, GEN_ID FROM VOLUNTEER WHERE VOL_EMAIL = :email");
        $stmt->execute([":email" => $email]);

        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$row) {return null;}

        $roles = $this->getRoles($row["VOL_ID"]);

        return new User(
            $row["VOL_EMAIL"],
            $row["VOL_LAST_NAME"],
            $row["VOL_FIRST_NAME"],
            $row["VOL_DATE_OF_BIRTH"],
            $row["VOL_PASSWORD"],
            $row["VOL_PHONE"],
            $row["GEN_ID"],
            $roles
        );
    }

    public function getRoles(int $id) : array {
        $stmt = $this->pdo->prepare(
            "SELECT FP.POS_NAME FROM VOLUNTEER_POSITION VP
                    JOIN FAGE_POSITION FP ON VP.POS_ID = FP.POS_ID
                    WHERE VP.VOL_ID = :userId;");
        $stmt->execute([":userId" => $id]);
        return $stmt->fetchAll(PDO::FETCH_COLUMN);
    }

    public function getGenders() : array {
        $stmt = $this->pdo->prepare("SELECT GEN_ID, GEN_NAME FROM GENDER");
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