<?php
namespace Sae\Fage\models\database\DataQuery;
use Sae\Fage\models\database\Database;

abstract class QueryObject {
    protected \PDO $pdo;

    public function __construct() {
        $db = new Database();
        $this->pdo = $db->getConnection();
    }
}
