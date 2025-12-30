<?php
namespace Sae\Fage\models;
use PDO;
use PDOException;
class Database {

    private static ?PDO $pdo = null;
    private string $host;
    private string $dbname;
    private string $username;
    private string $password;
    public function __construct()
    {
        $env = self::loadEnv();

        $this->host = $env['DB_HOST'];
        $this->dbname = $env['DB_NAME'];
        $this->username = $env['DB_USER'];
        $this->password = $env['DB_PWD'];
    }

    public function getConnection() : PDO {
        if (self::$pdo == null) {
            try {
                self::$pdo = new PDO("mysql:host=$this->host;dbname=$this->dbname", $this->username, $this->password);
            } catch (PDOException $e) {
                die('Connection failed: ');
            }
        }
        return self::$pdo;
    }

    private static function loadEnv() : array {
        return parse_ini_file(__DIR__ . '/../../.env');
    }
}
