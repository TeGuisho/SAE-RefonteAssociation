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
                SELECT PAG_ID, PAG_NAME, PAG_CREATED_AT, PAG_UPDATED_AT, PGC_ID FROM PAGE
                WHERE PAG_ID = :pageId
                ");
        $stmt->execute(["pageId" => $pageId]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);

        // Recupération des données d'associations
        $fetched_category = $this->getCategory($row['PGC_ID']);

        $authors = $this->getAuthors($row['PAG_ID']);
        $tags = $this->getTags($row['PAG_ID']) ?? [];

        return new Page(
            $row['PAG_ID'],
            $row['PAG_NAME'],
            $row['PAG_CREATED_AT'],
            $row['PAG_UPDATED_AT'],
            $fetched_category,
            $authors,
            $tags
        );
    }

    public function getCategory(int $idCategory) : string {
        $stmt = $this->pdo->prepare("SELECT PGC_NAME FROM PAGE_CATEGORY WHERE PGC_ID = :idCategory");
        $stmt->execute(["idCategory" => $idCategory]);
        return $stmt->fetch(PDO::FETCH_COLUMN);
    }

    public function getAuthors(int $pageId) : array {
        $stmt = $this->pdo->prepare("
            SELECT V.VOL_LAST_NAME, V.VOL_FIRST_NAME FROM AUTHOR A
            JOIN VOLUNTEER V ON A.VOL_ID = V.VOL_ID
            WHERE A.PAG_ID = :pageId
            ");
        $stmt->execute(["pageId" => $pageId]);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }

    public function getTags(int $pageId) : array {
        $stmt = $this->pdo->prepare("
            SELECT T.TAG_NAME FROM TAG T
            JOIN PAGE_TAG PT ON PT.TAG_ID = T.TAG_ID
            WHERE PT.PAG_ID = :pageId;
        ");
        $stmt->execute(["pageId" => $pageId]);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
}