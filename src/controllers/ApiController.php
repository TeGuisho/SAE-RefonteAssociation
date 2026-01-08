<?php
namespace Sae\Fage\controllers;
use Sae\Fage\models\data\JSONResponse;

abstract class ApiController implements IApiController {

    public function handle() : JSONResponse {
        return new JSONResponse([]);
    }
}