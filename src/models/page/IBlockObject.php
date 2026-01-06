<?php
namespace Sae\Fage\models\page;

interface IBlockObject {

    public static function getType(): string;
    public function render(array $data) : string;


}