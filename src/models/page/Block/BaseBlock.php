<?php

namespace Sae\Fage\models\page\Block;

use Sae\Fage\models\page\IBlockObject;

abstract class BaseBlock implements IBlockObject {

    public function __construct (protected array $data) {}
}