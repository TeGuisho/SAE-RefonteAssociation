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
        $stmt = $this->pdo->prepare("SELECT MIS_ID, MIS_NAME, MIS_CREATED_AT, MIS_MAX_VOLUNTEER, STA_NAME, C.CAT_NAME FROM MISSION 
                                    LEFT JOIN CATEGORY C ON C.CAT_ID = MIS_ID
                                    JOIN STATUS S ON s.STA_ID = C.STA_ID
                                    WHERE MIS_ID = :missionId");

        $stmt->execute([":missionId" => $missionId]);
        $rows = $stmt->fetch(PDO::FETCH_ASSOC);

        return new Mission(
            id: $rows["MIS_ID"],
            title: $rows["MIS_NAME"],
            createdAt: $rows["MIS_CREATED_AT"],
            maxVol: $rows["MIS_MAX_VOLUNTEER"],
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
            $missions[] = $this->getMission($id);
        }
        return $missions;
    }
}