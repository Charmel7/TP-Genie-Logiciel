# LMD

CLIENT (<u>id_client</u>, nom, prenom)

CHAMBRE (<u>id_chambre</u>, numero, type_chambre, prix)

RESERVATION (<u>id_reservation</u>, date_debut, date_fin, #id_client [UNIQUE], #id_chambre)

LÉGENDE : clé primaire soulignée — clé étrangère préfixée par #.
