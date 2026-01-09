<?php

namespace Sae\Fage\models\database\DataQuery;
use PDO;
use Sae\Fage\models\data\Mission;
use function Sodium\add;

class MissionQuery extends QueryObject
{
    public function __construct() {
        parent::__construct();
    }

    public function getMission(int $missionId): ?Mission {
        $stmt = $this->pdo->prepare("
        SELECT 
            MISSION.MIS_ID,
            MISSION.MIS_NAME,
            MISSION.MIS_CREATED_AT,
            MISSION.MIS_MAX_VOLUNTEER,
            MISSiON.MIS_DES,
            S.STA_NAME,
            C.CAT_NAME
        FROM MISSION
        LEFT JOIN CATEGORY C ON C.CAT_ID = MISSION.CAT_ID
        JOIN STATUS S ON S.STA_ID = MISSION.STA_ID
        WHERE MISSION.MIS_ID = :missionId
    ");

        $stmt->execute([":missionId" => $missionId]);
        $rows = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$rows) {
            return null;
        }

        return new Mission(
            id: $rows["MIS_ID"],
            title: $rows["MIS_NAME"],
            createdAt: $rows["MIS_CREATED_AT"],
            maxVol: $rows["MIS_MAX_VOLUNTEER"],
            description: $rows["MIS_DES"],
            status: $rows["STA_NAME"],
            category: $rows["CAT_NAME"],
        );
    }

    public function getAllMissions(): array {
        $stmt = $this->pdo->prepare("SELECT MIS_ID FROM MISSION");
        $stmt->execute();
        $ids = $stmt->fetchAll(PDO::FETCH_ASSOC);

        $missions = [];

        foreach ($ids as $id) {
            $missions[] = $this->getMission($id['MIS_ID']);
        }
        return $missions;
    }

    public function createMission(string $missionName) : ?Mission {
        $stmt = $this->pdo->prepare("CALL CREATE_MISSION(:missionName, 5, null, null, null, null)");
        $stmt->execute([":missionName" => $missionName]);

        $lastInsertId = $this->pdo->query("SELECT MAX(MIS_ID) FROM MISSION")->fetchColumn();
        return $this->getMission($lastInsertId);
    }

    public function affectParticipantToMission(int $missionId, array $participants) : bool {
        if( $participants === [] ) {
            return false;
        }

        $stmt = $this->pdo->prepare("CALL UPDATE_MISSION_PARTICIPANTS(:missionId, :partId, CURRENT_DATE, 10 )");
        $stmt->execute([":missionId" => $missionId,
            ":partId" => $participants]);

        return true;
    }


}