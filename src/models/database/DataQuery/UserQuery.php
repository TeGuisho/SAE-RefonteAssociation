<?php
namespace Sae\Fage\models\database\DataQuery;

use PDO;
use Sae\Fage\models\data\Address;
use Sae\Fage\models\data\User;

class UserQuery extends QueryObject{

    public function __construct(){
        parent::__construct();
    }

    public function getUser(string $email): ?User
    {
        $stmt = $this->pdo->prepare("
        SELECT
            V.vol_id,
            V.vol_email,
            V.vol_last_name,
            V.vol_first_name,
            V.vol_date_of_birth,
            V.vol_phone,
            V.vol_password,
            V.gen_id,
            V.adr_id,
            P.prf_name
        FROM VOLUNTEER V
        LEFT JOIN profession P ON P.prf_id = V.prf_id
        WHERE V.vol_email = :email
    ");

        $stmt->execute([':email' => trim($email)]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$row) {
            return null;
        }

        return new User(
            id: $row['vol_id'],
            email: $row['vol_email'],
            lastName: $row['vol_last_name'],
            firstName: $row['vol_first_name'],
            birthDate: $row['vol_date_of_birth'],
            pwd: $row['vol_password'],
            phone: $row['vol_phone'],
            profession: $row['prf_name'] ?? '',
            address: $this->getAddress($row['adr_id']),
            gender: $this->getGender($row['gen_id']),
            roles: $this->getRoles($row['vol_id']),
            diets: $this->getDiet($row['vol_id'])
        );
    }

    public function getAllUsers(int $start = 0, int $offset = 25): array {

        // TODO Ajout d'un offset et d'un start parce que charger une BD entière c'est pas forcément une bonne idée
        $result = [];

        $stmt = $this->pdo->prepare("
                SELECT VOL_EMAIL FROM VOLUNTEER;
        ");

        $stmt->execute();
        $emails = $stmt->fetchAll(PDO::FETCH_ASSOC);

        foreach ($emails as $email) {
            $result[] = $this->getUser($email["VOL_EMAIL"]);
        }

        return $result;
    }

    public function getRoles(int $id) : array {
        $stmt = $this->pdo->prepare(
            "SELECT FP.POS_NAME FROM VOLUNTEER_POSITION VP
                    JOIN FAGE_POSITION FP ON VP.POS_ID = FP.POS_ID
                    WHERE VP.VOL_ID = :userId;");
        $stmt->execute([":userId" => $id]);
        return $stmt->fetchAll(PDO::FETCH_COLUMN);
    }

    public function getAddress(?int $adr_id): ?Address
    {
        if ($adr_id === null) {
            return null;
        }

        $stmt = $this->pdo->prepare("
        SELECT
            A.adr_name,
            C.cty_name,
            C.cty_postal_code,
            CTR.ctr_name
        FROM address A
        JOIN city C ON C.cty_id = A.cty_id
        LEFT JOIN country CTR ON CTR.ctr_id = C.ctr_id
        WHERE A.adr_id = :adr_id
    ");

        $stmt->execute([':adr_id' => $adr_id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$row) {
            return null;
        }

        return new Address(
            $row['adr_name'],
            $row['cty_name'],
            $row['cty_postal_code'],
            $row['ctr_name']
        );
    }

    public function getGender(int $genId) : string {
        $stmt = $this->pdo->prepare("SELECT GEN_NAME FROM GENDER WHERE  GEN_ID = :genId;");
        $stmt->execute([":genId" => $genId]);
        return $stmt->fetch(PDO::FETCH_COLUMN);
    }

    public function getAllGenders() : array {
        $stmt = $this->pdo->prepare("SELECT GEN_ID, GEN_NAME FROM GENDER");
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getDiet(int $userId): array
    {
        $stmt = $this->pdo->prepare("
        SELECT D.die_name
        FROM volunteer_diet VD
        JOIN diet D ON D.die_id = VD.die_id
        WHERE VD.vol_id = :userId
    ");
        $stmt->execute([':userId' => $userId]);

        return $stmt->fetchAll(PDO::FETCH_COLUMN);
    }

    public function addUser(User $user) : ?User {
        $stmt = $this->pdo->prepare("CALL CREATE_NEW_USER(:email, :lastname, :firstname, :birthdate, :mdp, :phone, :gender)");
        $stmt->execute([
            ":email" =>$user->getEmail(),
            ":lastname" => $user->getLastName(),
            ":firstname" => $user->getFirstName(),
            ":birthdate" => $user->getBirthDate(),
            ":mdp" => $user->getHash(),
            ":phone" => $user->getPhone(),
            ":gender" => $user->getGender()
        ]);
        return $this->getUser($user->getEmail());
    }


}