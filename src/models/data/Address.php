<?php

namespace Sae\Fage\models\data;

class Address implements \JsonSerializable {

    public function __construct(
        private string $street,
        private string $city,
        private string $postal_code,
        private string $country
    ){}

    public function getStreet(): string {
        return $this->street;
    }
    public function getCity(): string {
        return $this->city;
    }
    public function getPostalCode(): string {
        return $this->postal_code;
    }
    public function getCountry(): string {
        return $this->country;
    }


    public function getJson() : array {
        return [
            'street' => $this->street,
            'city' => $this->city,
            'country' => $this->country,
        ];
    }

    public function jsonSerialize() : array {
        return $this->getJson();
    }
}

