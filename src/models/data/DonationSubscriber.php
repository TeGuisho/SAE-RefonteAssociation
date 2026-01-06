<?php

namespace Sae\Fage\models\data;

class DonationSubscriber {

    public function __construct(
        public string $email,
        public int $amount,
        public string $description,
        public string $organisationName = ''
    ){

    }
}

