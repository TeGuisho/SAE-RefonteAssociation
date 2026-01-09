<?php
namespace Sae\Fage\controllers;
use Sae\Fage\models\data\JSONResponse;

interface ApiController  {

    public function handle() : JSONResponse;
}