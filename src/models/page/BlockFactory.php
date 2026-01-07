<?php

namespace Sae\Fage\models\page;
use Sae\Fage\models\page\Block\{
    SummaryBlock,
    GoTopBlock,
    ListBlock,
    ParagraphBlock,
    SectionBlock,
    TitleBlock,
    HrBlock,
};
class BlockFactory {
    public static function make(array $data): ?IBlockObject {
        return match ($data['type']) {
            'title'      => new TitleBlock($data),
            'paragraph'  => new ParagraphBlock($data),
            'divider'    => new HrBlock($data),
            'list'       => new ListBlock($data),
            'section'    => new SectionBlock($data),
            'summary'    => new SummaryBlock($data),
            'go-top'     => new GoTopBlock($data),
            default      => throw new \RuntimeException("Unknown block type")
        };
    }
}