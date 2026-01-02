<?php
namespace Sae\Fage\models\database;
use PDO;
use PDOException;

class Database {

    private static ?PDO $pdo = null;

    public function __construct()
    {

    }

    public function getConnection() : PDO {

        if (self::$pdo == null) {
            $env = self::loadEnv();

            $host = $env['HOST'];
            $dbname = $env['DB_NAME'];
            $username = $env['DB_USER'];
            $password = $env['DB_PWD'];

            try {
                self::$pdo = new PDO("mysql:host=$host;dbname=$dbname", $username, $password);
            } catch (PDOException $e) {
                die('Connection failed'.$e->getMessage());
            }
        }
        return self::$pdo;
    }

    private static function loadEnv() : array {
        return parse_ini_file(__DIR__ . '/../../../.env');
    }

}
