# LMD

FOURNISSEUR (<u>id_four</u>, nom_fournisseur, adresse, telephone, email)

MEDICAMENT (<u>code_medic</u>, denomination, forme, dose en mg, prix_achat, prix_vente, qte_stock, date_expiration)

ACHAT (<u>num_achat</u>, date_achat, montant_total, mode_paiement, #id_four)

DETAIL_ACHAT (#<u>num_achat</u>, #<u>code_medic</u>, quantite, prix_unitaire)

LÉGENDE :
Clé primaire soulignée et clé étrangère préfixée par #.