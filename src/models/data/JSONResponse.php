<?php

namespace Sae\Fage\models\data;

class JSONResponse extends Response {
    public function __construct(mixed $data, int $status = 200)
    {
        parent::__construct(
            json_encode($data, JSON_UNESCAPED_UNICODE),
            $status,
            ['Content-Type' => 'application/json']
        );
    }
}
