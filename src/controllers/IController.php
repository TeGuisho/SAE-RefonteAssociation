<?php
namespace Sae\Fage\controllers;

interface IController {
    public function handle(...$params) : void;
}