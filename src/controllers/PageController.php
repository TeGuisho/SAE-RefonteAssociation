<?php
namespace Sae\Fage\controllers;
use RuntimeException;
use Sae\Fage\models\database\DataQuery\PageQuery;

class PageController extends Controller {

    private PageQuery $query;
    public function __construct() {
        parent::__construct();
        $this->query = new PageQuery();
    }

    public function handle(...$params) : void {

        $pageId = $params['pageId'] ?? null;
        if (empty($pageId)) throw new RuntimeException("PAGE NOT FOUND");

        $page = $this->query->getPage($pageId);

        // Mettre une exception à cet endroit
        if ($page === null) throw new RuntimeException("PAGE NOT FOUND");

        $data = ["page" => $page];

        $this->view("pages/$pageId", $data);
        exit;
    }


}
