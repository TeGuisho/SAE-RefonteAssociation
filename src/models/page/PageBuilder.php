<?php

namespace Sae\Fage\models\page;

class PageBuilder
{
    public static function render(array $page)
    {
        $html = '';
        foreach ($page['blocks'] as $blocks) {
            $block = BlockFactory::make($blocks['type']);

            if ($block === null) {
                continue;
            }

            $html .= $block->render($blocks);
        }

        return $html;
    }


}