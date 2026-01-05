<?php
namespace Sae\Fage\controllers;
use Sae\Fage\models\database\DataQuery\PageQuery;

class PageController extends Controller {

    private $query;
    public function __construct() {
        parent::__construct();
        $this->query = new PageQuery();
    }

    public function show(string $category, string $pageId) {
        echo "Category: $category, Page: $pageId";
    }


}
