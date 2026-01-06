<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\data\DonationSubscriber;
use Sae\Fage\models\database\DataQuery\DonationQuery;

class DonationController extends Controller {

    public function form() : void {

        $data = [
            'errors' => $_SESSION['errors'] ?? [],
            'email' => $_SESSION['old']['email'] ?? '',
            'amount' => $_SESSION['old']['amount'] ?? '',
            'description' => $_SESSION['old']['description'] ?? '',
            'organisationName' => $_SESSION['old']['organisationName'] ?? '',
            'success' => $_SESSION['success'] ?? '',
            '_csrf' => $_SESSION['_csrf'] ?? '',
        ];

        unset($_SESSION['old'], $_SESSION['success'], $_SESSION['errors']);
        $this->view('donation', $data);
    }

    public function submit() : void {
        unset($_SESSION['old'], $_SESSION['success'], $_SESSION['errors']);

        if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
            header('Location: /donation');
            exit;
        }

        $error_array = [];

        // CSRF check (basic)
        $csrfPost = $_POST['_csrf'] ?? '';
        if (empty($_SESSION['_csrf']) || $csrfPost !== $_SESSION['_csrf']) {
            $error_array['csrf'] = 'Requête invalide (CSRF).';
        }

        $email = filter_var(trim($_POST['email'] ?? ''), FILTER_SANITIZE_EMAIL);
        $amountRaw = $_POST['amount'] ?? '';
        $amount = filter_var($amountRaw, FILTER_VALIDATE_INT);
        $description = trim($_POST['description'] ?? '');
        $organisation = trim($_POST['organisationName'] ?? '');

        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $error_array['email'] = 'Adresse email invalide.';
        }

        if ($amount === false || $amount <= 0) {
            $error_array['amount'] = 'Le montant doit être un entier positif.';
        }

        if (strlen($description) === 0) {
            $error_array['description'] = 'La description est requise.';
        } elseif (strlen($description) > 1000) {
            $error_array['description'] = 'La description est trop longue (max 1000 caractères).';
        }

        if (strlen($organisation) > 255) {
            $error_array['organisationName'] = 'Le nom de l\'organisation est trop long (max 255).';
        }

        if (!empty($error_array)) {
            $_SESSION['errors'] = $error_array;
            $_SESSION['old'] = [
                'email' => $email,
                'amount' => $amountRaw,
                'description' => $description,
                'organisationName' => $organisation,
            ];

            header('Location: /donation');
            exit;
        }

        $donation = new DonationSubscriber($email, (int)$amount, $description, $organisation);

        $query = new DonationQuery();
        try {
            // Normaliser organisation en NULL si vide
            $nomOrganisme = $organisation !== '' ? $organisation : null;
            $nomActeur = null; // formulaire actuel ne fournit pas le nom du particulier
            $query->createDonation((int)$amount, null, $description, $nomActeur, $nomOrganisme);
             // Message de succès plus explicite
             $_SESSION['success'] = 'Merci pour votre don — nous l\'avons enregistré avec succès.';
        } catch (\PDOException $e) {
            // Si la procédure a signalé une erreur métier (SQLSTATE 45000), remonter le message clair
            $msg = 'Impossible de traiter votre don. Veuillez réessayer plus tard.';
            if ($e->getCode() === '45000') {
                $msg = $e->getMessage();
            }

            $_SESSION['errors'] = ['db' => $msg];
            $_SESSION['old'] = [
                'email' => $email,
                'amount' => $amountRaw,
                'description' => $description,
                'organisationName' => $organisation,
            ];

            header('Location: /donation');
            exit;
        } catch (\Exception $e) {
            $_SESSION['errors'] = ['db' => 'Une erreur inattendue est survenue. Veuillez contacter le support.'];
            $_SESSION['old'] = [
                'email' => $email,
                'amount' => $amountRaw,
                'description' => $description,
                'organisationName' => $organisation,
            ];

            header('Location: /donation');
            exit;
        }

        header('Location: /donation');
        exit;
    }
}

