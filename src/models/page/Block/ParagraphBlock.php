<?php
namespace Sae\Fage\models\page\Block;


class ParagraphBlock extends BaseBlock {
    public static function getType(): string {
        return ParagraphBlock::class;
    }
    public function render(array $data): string {
        return "<p>".nl2br(htmlspecialchars_decode($this->data['content']))."</p>";
    }
}