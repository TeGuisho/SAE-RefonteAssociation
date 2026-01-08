<?php
namespace Sae\Fage\models\database\DataQuery;

use Sae\Fage\models\data\DonationSubscriber;

class DonationQuery extends QueryObject {
    public function __construct() {
        parent::__construct();
    }

    /**
     * Crée une donation en appelant la procédure stockée CREATE_DONATION.
     *
     * @param int $montant
     * @param string|null $dateDonation  Date au format 'YYYY-MM-DD' ou NULL
     * @param string|null $description
     * @param string|null $nomActeur     Pour un particulier (NOM_ACTEUR)
     * @param string|null $nomOrganisme  Pour un organisme (NOM_ORGANISME)
     *
     * @throws \PDOException en cas d'erreur SQL renvoyée par la procédure
     */
    public function createDonation(int $montant, ?string $dateDonation, ?string $description, ?string $nomActeur = null, ?string $nomOrganisme = null) : void {
        $stmt = $this->pdo->prepare("CALL CREATE_DONATION(:montant, :dateDonation, :description, :nomActeur, :nomOrganisme)");
        $stmt->execute([
            ":montant" => $montant,
            ":dateDonation" => $dateDonation,
            ":description" => $description,
            ":nomActeur" => $nomActeur,
            ":nomOrganisme" => $nomOrganisme
        ]);
        $stmt->closeCursor();
    }

    // wrapper pour compatibilité avec le controller existant qui appelle saveDonation
    public function saveDonation(DonationSubscriber $donation) : void {
        // Normaliser : trim et convertir chaine vide en null pour nom organisme
        $nomOrganisme = trim($donation->organisationName ?? '');
        if ($nomOrganisme === '') {
            $nomOrganisme = null;
        }

        // Dans ce système, si organisationName est renseigné, on considère qu'il s'agit d'un organisme ;
        // sinon on considère le don comme venant d'un particulier (nomActeur non fourni ici).
        $nomActeur = null; // le formulaire actuel ne collecte pas le nom du particulier

        $this->createDonation(
            $donation->amount,
            null,
            $donation->description,
            $nomActeur,
            $nomOrganisme
        );
    }
}
