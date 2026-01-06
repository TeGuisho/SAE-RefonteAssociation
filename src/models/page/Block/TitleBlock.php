<?php

namespace Sae\Fage\models\page\Block;

class TitleBlock extends BaseBlock {

    public  static function getType(): string {
        return TitleBlock::class;
    }

    public function render(array $data): string
    {
        $level = $this->data['level'] ?? 1;
        $id = $this->data['id'] ?? null;
        $content = htmlspecialchars($this->data['content']);

        $idAttr = $id ? "id=\"$id\"" : "";

        return "<h$level $idAttr>$content</h$level>";
    }
}
