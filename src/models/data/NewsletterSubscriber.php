<?php

namespace Sae\Fage\models\data;

class NewsletterSubscriber {

    public function __construct(
        public string $email,
        public string $firstName,
        public string $lastName
    ){

    }
}