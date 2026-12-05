
## 1. Entités

- FOURNISSEUR - partenaire auprès duquel la pharmacie commande.
- MEDICAMENT- produit géré en stock.
- ACHAT -commande passée à un fournisseur.

## 2. Propriétés

**FOURNISSEUR**: id_four, nom_fournisseur, adresse, telephone, email.

**MEDICAMENT** : code_medic, denomination, forme, dose en mg, prix_achat, prix_vente, qte_stock, date_expiration.

**ACHAT** : num_achat, date_achat, montant_total, mode_paiement.

## 3. Identifiants

- FOURNISSEUR -> id_four
- MEDICAMENT-> code_medic
- ACHAT-> num_achat

## 4. Associations et cardinalités

**COMMANDER** - entre FOURNISSEUR et ACHAT.
- Côté FOURNISSEUR (1,1): un achat est commandé auprès d'un seul fournisseur.
- Côté ACHAT (0,n) :un fournisseur reçoit zéro à plusieurs achats.

**CONTENIR** — entre ACHAT et MEDICAMENT (association porteuse).
- Côté ACHAT (0,n) : un médicament figure dans zéro à plusieurs achats.
- Côté MEDICAMENT (1,n) : un achat contient au moins un médicament.
- Attributs portés : quantite, prix_unitaire.

## Légende

Clé primaire soulignée — clé étrangère préfixée par #.