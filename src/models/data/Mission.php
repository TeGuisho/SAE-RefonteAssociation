<?php

namespace Sae\Fage\models\data;


class Mission implements \JsonSerializable{
    public function __construct(
        private int $id,
        private string $title,
        private string $createdAt,
        private int $maxVol,
        private string $description,
        private string $status,
        private ?string $category = ''
    ) {}

    public function getId(): int {
        return $this->id;
    }
    public function getTitle(): string {
        return $this->title;
    }
    public function getCreatedAt(): string {
        return $this->createdAt;
    }
    public function getMaxVol(): int {
        return $this->maxVol;
    }
    public function getStatus(): int {
        return $this->status;
    }

    public function getDescription(): string {
        return $this->description;
    }

    public function getCategory(): string {
        return $this->category;
    }

    public function getJson(): array {
        return [
            'id' => $this->id,
            'title' => $this->title,
            'createdAt' => $this->createdAt,
            'maxVol' => $this->maxVol,
            'description' => $this->description,
            'status' => $this->status,
            'category' => $this->category,
        ];
    }

    public function jsonSerialize(): array {
        return $this->getJson();
    }


}