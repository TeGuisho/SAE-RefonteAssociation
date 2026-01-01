<?php
namespace Sae\Fage\models\database\DataQuery;

use Sae\Fage\models\data\NewsletterSubscriber;
use Sae\Fage\models\database\Database;

class NewsletterQuery {
    private \PDO $pdo;

    public function __construct() {
        $db = new Database();
        $this->pdo = $db->getConnection();
    }

    public function subscribe(NewsletterSubscriber $subscriber) : void {
        $stmt = $this->pdo->prepare("CALL CREATE_NEWSLETTER_SUB(:email, :firstname, :lastname)");
        $stmt->execute([":email" => $subscriber->email, ":firstname" => $subscriber->firstName, ":lastname" => $subscriber->lastName]);
        $stmt->closeCursor();
    }

    public function emailExists(string $email) : bool {
        $stmt = $this->pdo->prepare("SELECT COUNT(*) FROM NEWSLETTER_SUB  WHERE SUB_EMAIL = :email");
        $stmt->execute([":email" => $email]);

        return $stmt->fetchColumn() > 0;
    }
}