<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\data\JSONResponse;

class GetUsersController extends ApiController {

    public function handle() : JSONResponse {

        $user = [
            'id' => 1,
            'civilite' => 'M.',
            'prenom' => 'Jean',
            'nom' => 'Dupont',
            'email' => 'jean.dupont@example.com',
            'tel' => '06 12 34 56 78',
            'dateNaissance' => '1985-03-15',
            'role' => 'admin',
            'adresse' => '12 rue de la Paix',
            'ville' => 'Paris',
            'pays' => 'France',
            'profession' => '',
            'regimeAlimentaire' => ''
        ];

        return new JsonResponse($user);
    }
}
