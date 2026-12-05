-- Jeu de données fictives ; les hash d'authentification sont à générer par l'application.
USE africa_business;

INSERT INTO Service(libelle) VALUES
 ('Direction Generale'),('Commercial'),('Achats'),
 ('Magasin'),('Comptabilite'),('Ressources humaines');

INSERT INTO Employe(nom,prenoms,adresse,telephone,email,fonction,idService) VALUES
 ('ADJOVI','Marc','Cotonou','97000001','marc@africa.bj','Directeur',1),
 ('HOUNKPATIN','Sandrine','Cotonou','97000002','sandrine@africa.bj','Commercial',2),
 ('DOSSOU','Ariel','Abomey-Calavi','97000003','ariel@africa.bj','Commercial',2),
 ('AGBO','Fabrice','Porto-Novo','97000004','fabrice@africa.bj','Responsable achats',3),
 ('TOGNON','Judith','Cotonou','97000005','judith@africa.bj','Magasinier',4),
 ('ALLADAYE','Estelle','Cotonou','97000006','estelle@africa.bj','Comptable',5),
 ('GBEDO','Carine','Cotonou','97000007','carine@africa.bj','Charge RH',6);

INSERT INTO Role(libelle) VALUES
 ('ADMIN'),('DIRECTEUR'),('COMMERCIAL'),('ACHATS'),('MAGASINIER'),('COMPTABLE'),('RH');

INSERT INTO Privilege(libelle,ressource) VALUES
 ('GERER_CLIENTS','Client'),('GERER_VENTES','Vente'),
 ('GERER_STOCK','Produit et MouvementStock'),
 ('GERER_FACTURES','Facture'),('GERER_PAIEMENTS','Paiement'),
 ('GERER_ACHATS','Fournisseur et CommandeFournisseur'),
 ('GERER_EMPLOYES','Employe'),('CONSULTER_RAPPORTS','Rapports'),
 ('ADMINISTRER_UTILISATEURS','Utilisateur'),('SAUVEGARDER_RESTAURER','Base');

INSERT INTO RolePrivilege(idRole,idPrivilege)
SELECT r.idRole,p.idPrivilege FROM Role r CROSS JOIN Privilege p
WHERE r.libelle='ADMIN'
   OR (r.libelle='DIRECTEUR' AND p.libelle='CONSULTER_RAPPORTS')
   OR (r.libelle='COMMERCIAL' AND p.libelle IN ('GERER_CLIENTS','GERER_VENTES'))
   OR (r.libelle='ACHATS' AND p.libelle='GERER_ACHATS')
   OR (r.libelle='MAGASINIER' AND p.libelle='GERER_STOCK')
   OR (r.libelle='COMPTABLE' AND p.libelle IN ('GERER_FACTURES','GERER_PAIEMENTS','CONSULTER_RAPPORTS'))
   OR (r.libelle='RH' AND p.libelle='GERER_EMPLOYES');

-- Valeur fictive : l'application doit générer un hash Argon2id avant l'insertion.
INSERT INTO Utilisateur(login,motDePasse,idEmploye,idRole) VALUES
 ('madjovi',       'HASH_ARGON2ID_A_GENERER',1,2),
 ('shounkpatin',   'HASH_ARGON2ID_A_GENERER',2,3),
 ('adossou',       'HASH_ARGON2ID_A_GENERER',3,3),
 ('fagbo',         'HASH_ARGON2ID_A_GENERER',4,4),
 ('jtognon',       'HASH_ARGON2ID_A_GENERER',5,5),
 ('aalladaye',     'HASH_ARGON2ID_A_GENERER',6,6),
 ('cgbedo',        'HASH_ARGON2ID_A_GENERER',7,7);

INSERT INTO Client(nom,prenoms,adresse,telephone,email,dateInscription) VALUES
 ('KOUDJO','Pascal','Cotonou','96000001','pascal@mail.bj','2026-01-10'),
 ('SOGLO','Mireille','Parakou','96000002','mireille@mail.bj','2026-02-05'),
 ('BIAOU','Edgar','Abomey','96000003','edgar@mail.bj','2026-03-12'),
 ('LOKO','Nadege','Porto-Novo','96000004','nadege@mail.bj','2026-04-20');

INSERT INTO Fournisseur(raisonSociale,adresse,telephone,email) VALUES
 ('TechImport SARL','Cotonou','95000001','contact@techimport.bj'),
 ('OfficePlus','Lome','95000002','sales@officeplus.tg');

INSERT INTO Categorie(libelle) VALUES ('Ordinateurs'),('Peripheriques'),('Bureautique');

INSERT INTO Produit(reference,designation,prixVente,quantiteStock,seuilAlerte,idCategorie) VALUES
 ('PC-001','Ordinateur portable 15 pouces',350000,20,3,1),
 ('PC-002','Ordinateur de bureau',280000,10,3,1),
 ('SO-001','Souris sans fil',5000,100,10,2),
 ('CL-001','Clavier USB',8000,60,10,2),
 ('IM-001','Imprimante laser',120000,8,2,3),
 ('PA-001','Rame de papier A4',3500,200,20,3),
 ('EC-001','Ecran 24 pouces',95000,5,2,2);

INSERT INTO Vente(dateVente,montantTotal,idClient,idCommercial) VALUES
 ('2026-10-02',1055000,1,2),
 ('2026-10-15',  23000,2,3),
 ('2026-11-03', 120000,1,2),
 ('2026-11-20', 560000,3,3),
 ('2026-11-28',  12000,1,2);

INSERT INTO LigneVente(quantite,prixUnitaire,idVente,idProduit) VALUES
 (3,350000,1,1),(1,5000,1,3),
 (2,5000,2,3),(1,8000,2,4),(1,5000,2,3),
 (1,120000,3,5),
 (2,280000,4,2),
 (1,5000,5,3),(2,3500,5,6);

-- Les quantités initiales du catalogue sont le stock d'ouverture.
-- Enregistrer les sorties issues des ventes et les déduire du stock disponible.
INSERT INTO MouvementStock(type,quantite,idProduit)
SELECT 'SORTIE',quantite,idProduit FROM LigneVente;

UPDATE Produit p
JOIN (SELECT idProduit,SUM(quantite) AS q
      FROM LigneVente GROUP BY idProduit) v ON v.idProduit=p.idProduit
SET p.quantiteStock=p.quantiteStock-v.q;

INSERT INTO Facture(numeroFacture,dateFacture,montantTotal,statut,idVente) VALUES
 ('FAC-2026-001','2026-10-02',1055000,'PAYEE',1),
 ('FAC-2026-002','2026-10-15',23000,'PARTIELLE',2),
 ('FAC-2026-003','2026-11-03',120000,'IMPAYEE',3),
 ('FAC-2026-004','2026-11-20',560000,'PARTIELLE',4),
 ('FAC-2026-005','2026-11-28',12000,'IMPAYEE',5);

-- Copie des lignes de vente dans la facture pour conserver le détail facturé.
INSERT INTO LigneFacture(quantite,prixUnitaire,idFacture,idProduit)
SELECT lv.quantite,lv.prixUnitaire,f.idFacture,lv.idProduit
FROM Facture f JOIN LigneVente lv ON lv.idVente=f.idVente;

INSERT INTO Paiement(datePaiement,montant,modePaiement,idFacture) VALUES
 ('2026-10-02',1055000,'VIREMENT',1),
 ('2026-10-16', 10000,'ESPECES',2),
 ('2026-11-22',300000,'MOBILE_MONEY',4);

INSERT INTO CommandeFournisseur(dateCommande,statut,montantTotal,idFournisseur,idResponsableAchats) VALUES
 ('2026-09-20','RECUE',3000000,1,4),
 ('2026-11-25','EN_COURS',500000,2,4);

INSERT INTO LigneCommandeFournisseur(quantite,prixAchat,idCommande,idProduit) VALUES
 (10,300000,1,1),
 (100,3000,2,6),(40,5000,2,4);

-- Seule la commande reçue alimente le stock ; la commande en cours ne le fait pas.
INSERT INTO MouvementStock(type,quantite,idProduit)
SELECT 'ENTREE',lc.quantite,lc.idProduit
FROM LigneCommandeFournisseur lc
JOIN CommandeFournisseur cf ON cf.idCommande=lc.idCommande
WHERE cf.statut='RECUE';

UPDATE Produit p
JOIN (SELECT lc.idProduit,SUM(lc.quantite) AS q
      FROM LigneCommandeFournisseur lc
      JOIN CommandeFournisseur cf ON cf.idCommande=lc.idCommande
      WHERE cf.statut='RECUE'
      GROUP BY lc.idProduit) r ON r.idProduit=p.idProduit
SET p.quantiteStock=p.quantiteStock+r.q;

-- Modification et suppression
UPDATE Produit SET prixVente = 360000 WHERE reference = 'PC-001';
UPDATE Client  SET telephone = '96000099' WHERE idClient = 4;
DELETE FROM Fournisseur
 WHERE idFournisseur NOT IN (SELECT idFournisseur FROM CommandeFournisseur);

