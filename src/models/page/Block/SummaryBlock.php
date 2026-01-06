<?php
namespace Sae\Fage\models\page\Block;
use Sae\Fage\models\page\IBlockObject;
use Sae\Fage\models\page\BlockFactory;
class SummaryBlock implements IBlockObject {

    public static function getType(): string {
        return SummaryBlock::class;
    }
    public function render(array $data): string {
        $id = htmlspecialchars($data['id'] ?? '');
        $html = "<section class='forum-section' id='$id'>";

        foreach ($data['blocks'] as $blockData) {
            $block = BlockFactory::make($blockData['type']);
            if ($block) {
                $html .= $block->render($blockData);
            }
        }

        $html .= "</section>";
        return $html;
    }
}