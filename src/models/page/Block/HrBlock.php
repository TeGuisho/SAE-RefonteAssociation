<?php

namespace Sae\Fage\models\page\Block;

class HrBlock extends BaseBlock {

    public static function getType(): string {
        return HrBlock::class;
    }
    public function render(array $data): string {
        return "<hr>";
    }
}
