<?php

namespace Sae\Fage\controllers;

use Sae\Fage\models\data\DonationSubscriber;
use Sae\Fage\models\database\DataQuery\DonationQuery;

class DonationController extends Controller {

    public function form() : void {

        if (empty($_SESSION['_csrf'])) {
            $_SESSION['_csrf'] = bin2hex(random_bytes(16));
        }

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

        $csrfPost = $_POST['_csrf'] ?? '';
        if (empty($_SESSION['_csrf']) || $csrfPost !== $_SESSION['_csrf']) {
            $error_array['csrf'] = 'Requête invalide (CSRF).';
        }

        $email = filter_var(trim($_POST['email'] ?? ''), FILTER_SANITIZE_EMAIL);
        $amountRaw = $_POST['amount'] ?? '';
        $amountFloat = is_numeric($amountRaw) ? (float)$amountRaw : false;
        $descriptionRaw = trim($_POST['description'] ?? '');
        $description = $descriptionRaw === '' ? null : $descriptionRaw;
        $organisation = trim($_POST['organisationName'] ?? '');
        $nomActeur = trim($_POST['nomActeur'] ?? '');

        // récupération de la date envoyée par le navigateur (format attendu YYYY-MM-DD)
        $dateRaw = trim($_POST['dateDonation'] ?? '');
        $dateDonation = null;
        if ($dateRaw !== '') {
            // validation simple : regex puis checkdate
            if (preg_match('/^(\d{4})-(\d{2})-(\d{2})$/', $dateRaw, $m)) {
                $y = (int)$m[1];
                $mo = (int)$m[2];
                $d = (int)$m[3];
                if (checkdate($mo, $d, $y)) {
                    $dateDonation = sprintf('%04d-%02d-%02d', $y, $mo, $d);
                } else {
                    $error_array['dateDonation'] = 'Date de donation invalide.';
                }
            } else {
                $error_array['dateDonation'] = 'Format de date invalide (attendu YYYY-MM-DD).';
            }
        } else {
            // si aucune date fournie par le navigateur, on considère que c'est une erreur métier
            $error_array['dateDonation'] = 'La date de donation du navigateur est requise.';
        }

        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $error_array['email'] = 'Adresse email invalide.';
        }

        if ($amountFloat === false || $amountFloat <= 0) {
            $error_array['amount'] = 'Le montant doit être un nombre strictement positif.';
        }

        if ($description !== null && strlen($description) > 1000) {
            $error_array['description'] = 'La description est trop longue (max 1000 caractères).';
        }

        if (strlen($organisation) > 255) {
            $error_array['organisationName'] = 'Le nom de l\'organisation est trop long (max 255).';
        }

        if (strlen($nomActeur) > 255) {
            $error_array['nomActeur'] = 'Le nom de l\'acteur est trop long (max 255).';
        }

        if ($nomActeur === '' && $organisation === '') {
            $error_array['actorOrOrg'] = 'Veuillez renseigner le nom du particulier ou le nom de l\'organisme.';
        }

        if (!empty($error_array)) {
            $_SESSION['errors'] = $error_array;
            $_SESSION['old'] = [
                'email' => $email,
                'amount' => $amountRaw,
                'description' => $descriptionRaw,
                'organisationName' => $organisation,
                'nomActeur' => $nomActeur,
            ];

            header('Location: /donation');
            exit;
        }

        $amountInt = (int) round($amountFloat);

        $donation = new DonationSubscriber($email, $amountInt, $description, $organisation);

        $query = new DonationQuery();
        try {
            $nomOrganisme = $organisation !== '' ? $organisation : null;
            $nomAct = $nomActeur !== '' ? $nomActeur : null;
            // passer la date fournie par le navigateur (format YYYY-MM-DD) à la procédure
            $query->createDonation((int)$amountInt, $dateDonation, $description, $nomAct, $nomOrganisme);
            $_SESSION['success'] = 'Merci pour votre don — nous l\'avons enregistré avec succès.';
            header('Location: /');
            exit;
        } catch (\PDOException $e) {
            $msg = 'Impossible de traiter votre don. Veuillez réessayer plus tard.';
            if ($e->getCode() === '45000') {
                $msg = $e->getMessage();
            }

            $_SESSION['errors'] = ['db' => $msg];
            $_SESSION['old'] = [
                'email' => $email,
                'amount' => $amountRaw,
                'description' => $descriptionRaw,
                'organisationName' => $organisation,
                'nomActeur' => $nomActeur,
            ];

            header('Location: /donation');
            exit;
        } catch (\Exception $e) {
            $_SESSION['errors'] = ['db' => 'Une erreur inattendue est survenue. Veuillez contacter le support.'];
            $_SESSION['old'] = [
                'email' => $email,
                'amount' => $amountRaw,
                'description' => $descriptionRaw,
                'organisationName' => $organisation,
                'nomActeur' => $nomActeur,
            ];

            header('Location: /donation');
            exit;
        }
    }
}
