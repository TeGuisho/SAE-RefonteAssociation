<?php

namespace Sae\Fage\models\page\Block;


class ListBlock extends BaseBlock {

    public static function getType(): string {
        return ListBlock::class;
    }
    public function render(): string {

        $tag = $this->data['ordered'] ? 'ol' : 'ul';
        $items = '';

        foreach ($this->data['items'] as $item) {
            $items .= "<li>" . htmlspecialchars($item) . "</li>";
        }

        return "<$tag>$items</$tag>";
    }
}
