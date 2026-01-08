<?php
namespace Sae\Fage\models\data;
class Response
{
    public function __construct(
        protected string $body,
        protected int $status = 200,
        protected array $headers = []
    ) {}

    public function send(): void
    {
        http_response_code($this->status);
        foreach ($this->headers as $key => $value) {
            header("$key: $value");
        }
        echo $this->body;
    }

    public function getBody(): string {
        return $this->body;
    }

    public function getStatus(): int {
        return $this->status;
    }

    public function getHeaders(): array {
        return $this->headers;
    }
}