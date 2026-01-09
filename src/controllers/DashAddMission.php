<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\database\DataQuery\MissionQuery;

class DashAddMission extends Controller
{
    private MissionQuery $missionQuery;

    public function __construct() {
        parent::__construct();
        $this->missionQuery = new MissionQuery();
    }

    public function handle(...$params): void
    {
        if (count($params) !== 0) {
            return;
        }

        $name = $_POST['name'];
        $participant = $_POST['participants'] ?? [];

        $mission = $this->missionQuery->createMission($name);

        var_dump($mission);
        $this->missionQuery->affectParticipantToMission($mission->getId(), $participant);
    }

}