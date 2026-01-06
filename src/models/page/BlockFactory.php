<?php

namespace Sae\Fage\models\page;
use Sae\Fage\models\page\Block\{SummaryBlock};
class BlockFactory {
    private static array $map = [
        'summary'   => SummaryBlock::class,
    ];

    public static function make(string $type): ?IBlockObject {
        if (!isset(self::$map[$type])) {
            return null;
        }
        $class = self::$map[$type];
        return new $class();
    }
}