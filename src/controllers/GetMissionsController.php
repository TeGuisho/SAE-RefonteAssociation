<?php

namespace Sae\Fage\controllers;
use Sae\Fage\models\Auth;
use Sae\Fage\models\data\JSONResponse;
use Sae\Fage\models\database\DataQuery\MissionQuery;
use Sae\Fage\models\database\DataQuery\UserQuery;

class GetMissionsController implements ApiController {
    private MissionQuery $query;
    public function __construct() {
        $this->query = new MissionQuery();
    }

    public function handle(): JSONResponse
    {
//        if(!Auth::requireRole("Root")) return new JSONResponse(["Message :" => "Unauthorized"], 401);
        $missions = $this->query->getAllMissions();
        $missionsArray = array_map(fn($m) => $m->getJson(), $missions);

        return new JSONResponse(['missions' => $missionsArray] );
    }
}
