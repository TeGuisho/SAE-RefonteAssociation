<?php
namespace Sae\Fage\models\page\Block;
class SummaryBlock extends BaseBlock {

    public static function getType(): string {
        return SummaryBlock::class;
    }
    public function render(): string {

        $html = '<div class="forum-summary"><h1>Sommaire</h1><ol>';

        foreach ($this->data['anchors'] as $anchor) {
            $id = htmlspecialchars($anchor['id']);
            $label = htmlspecialchars($anchor['label']);
            $html .= "<li><a href=\"#$id\">$label</a></li>";
        }

        $html .= '</ol></div>';

        return $html;
    }
}