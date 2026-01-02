<?php
namespace Sae\Fage\models\database\DataQuery;

use PDO;
use Sae\Fage\models\data\User;

class LoginQuery extends QueryObject{

    public function __construct(){
        parent::__construct();
    }

    public function getUser($email) : User | null{
        $stmt = $this->pdo->prepare("
            SELECT EMAIL, NOM, PRENOM, DATE_NAISSANCE, TEL, PASSWORD FROM BENEVOLE WHERE EMAIL = :email");
        $stmt->execute([":email" => $email]);

        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$row) {return null;}

        return new User($row["EMAIL"], $row["NOM"], $row["PRENOM"], $row["DATE_NAISSANCE"], $row["TEL"], $row["PASSWORD"]);
    }

    public function getGenders() : array {
        $stmt = $this->pdo->prepare("SELECT LABEL FROM GENRE");
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_COLUMN);
    }
}