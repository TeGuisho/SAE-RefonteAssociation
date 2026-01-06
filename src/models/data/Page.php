<?php
namespace Sae\Fage\models\data;
class Page {
    public function __construct(
        public int $id,
        public string $title,
        public string $create_at,
        public string $update_at,
        public string $category,
        public array $authors,
        public array $tags = [],
    ){}
}