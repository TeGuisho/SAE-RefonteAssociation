<?php

namespace Sae\Fage\models\page\Block;
use Sae\Fage\models\page\BlockFactory;

class SectionBlock extends BaseBlock
{
    public static function getType() : string
    {
        return SectionBlock::class;
    }
    public function render(): string
    {
        $id = $this->data['id'] ?? null;
        $class = $this->data['class'] ?? 'forum-section';
        $blocks = $this->data['blocks'] ?? [];

        $idAttr = $id ? "id=\"$id\"" : "";

        $html = "<section class=\"$class\" $idAttr>";

        foreach ($blocks as $blockData) {
            $block = BlockFactory::make($blockData);
            $html .= $block->render();
        }

        $html .= "</section>";

        return $html;
    }
}