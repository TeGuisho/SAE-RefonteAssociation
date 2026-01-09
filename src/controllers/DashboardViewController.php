<?php
namespace Sae\Fage\controllers;

use Sae\Fage\models\Auth;

class DashboardViewController extends Controller {
    public function __construct()
    {
        parent::__construct();
    }

    public function handle(...$params): void
    {
        Auth::hasAnyRole(["Administrateur", "Root" ]);
        $this->viewNoComponent('dashboard');
    }
}