<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\Auth;
use Sae\Fage\models\data\JSONResponse;
use Sae\Fage\models\database\DataQuery\UserQuery;

class GetUsersController implements ApiController {

    private UserQuery $userQuery;
    public function __construct() {
        $this->userQuery = new UserQuery();
    }

    public function handle(): JSONResponse
    {
        if(!Auth::requireRole("Root")) return new JSONResponse(["Message :" => "Unauthorized"], 401);
        $user = $this->userQuery->getAllUsers();

        return new JSONResponse(['users' => $user] );
    }
}
