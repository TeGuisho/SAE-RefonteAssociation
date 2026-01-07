<?php
namespace Sae\Fage\models\database\DataQuery;
use PDO;
use Sae\Fage\models\data\Page;

class PageQuery extends QueryObject {
    public function __construct() {
        parent::__construct();
    }

    public function getPage(string $pageId) : ?Page{

        $stmt = $this->pdo->prepare("
                SELECT ID_PAGE, TITRE, CREATED_AT, UPDATED_AT, ID_PAGE_CATEGORY FROM PAGES 
                WHERE ID_PAGE = :pageId
                ");
        $stmt->execute(["pageId" => $pageId]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        // Recupération des données d'associations
        $fetched_category = $this->getCategory($row['ID_PAGE_CATEGORY']);

        $authors = $this->getAuthors($row['ID_PAGE']);
        $tags = $this->getTags($row['ID_PAGE']) ?? [];

        return new Page(
            $row['ID_PAGE'],
            $row['TITRE'],
            $row['CREATED_AT'],
            $row['UPDATED_AT'],
            $fetched_category,
            $authors,
            $tags
        );
    }

    public function getCategory(int $idCategory) : string {
        $stmt = $this->pdo->prepare("SELECT LABEL FROM PAGE_CATEGORY WHERE ID_PAGE_CATEGORY = :idCategory");
        $stmt->execute(["idCategory" => $idCategory]);
        return $stmt->fetch(PDO::FETCH_COLUMN);
    }

    public function getAuthors(int $pageId) : array {
        $stmt = $this->pdo->prepare("
            SELECT B.NOM, B.PRENOM FROM AUTHORS A
            JOIN BENEVOLE B ON A.ID_BENEVOLE = B.ID_BENEVOLE
            WHERE A.ID_PAGE = :pageId
            ");
        $stmt->execute(["pageId" => $pageId]);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getTags(int $pageId) : array {
        $stmt = $this->pdo->prepare("
            SELECT T.LABEL FROM TAG T
            JOIN TAG_PAGE TP ON TP.ID_TAG = T.ID_TAG
            WHERE TP.ID_PAGE = :pageId;
        ");
        $stmt->execute(["pageId" => $pageId]);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
}