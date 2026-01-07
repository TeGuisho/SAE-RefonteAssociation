<?php

namespace Sae\Fage\Models\page\Block;

class GoTopBlock extends BaseBlock {

    public static function getType () : string {
        return GoTopBlock::class;
    }

    public function render () : string {
        $target = 'top';

        return "
        <div class=\"gotop\">
            <a href=\"#$target\">
                <img src=\"/assets/img/icons/icons8-chevron-24.png\" alt='Icone vers le haut'>
            </a>
        </div>
        ";
    }
}