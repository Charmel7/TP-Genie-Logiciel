-- Remplacer chaque secret indicatif par un mot de passe unique avant exécution.
CREATE USER 'admin_africa'@'localhost'      IDENTIFIED BY 'REMPLACER_PAR_SECRET_ADMIN';
CREATE USER 'commercial_africa'@'localhost' IDENTIFIED BY 'REMPLACER_PAR_SECRET_COMMERCIAL';
CREATE USER 'magasinier_africa'@'localhost' IDENTIFIED BY 'REMPLACER_PAR_SECRET_MAGASINIER';
CREATE USER 'comptable_africa'@'localhost'  IDENTIFIED BY 'REMPLACER_PAR_SECRET_COMPTABLE';
CREATE USER 'rh_africa'@'localhost'         IDENTIFIED BY 'REMPLACER_PAR_SECRET_RH';
CREATE USER 'achats_africa'@'localhost'     IDENTIFIED BY 'REMPLACER_PAR_SECRET_ACHATS';
CREATE USER 'lecteur_africa'@'localhost'    IDENTIFIED BY 'REMPLACER_PAR_SECRET_DIRECTION';

GRANT ALL PRIVILEGES ON africa_business.* TO 'admin_africa'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.Client     TO 'commercial_africa'@'localhost';
GRANT SELECT, INSERT, UPDATE         ON africa_business.Vente      TO 'commercial_africa'@'localhost';
GRANT SELECT, INSERT, UPDATE         ON africa_business.LigneVente TO 'commercial_africa'@'localhost';
GRANT SELECT, INSERT                 ON africa_business.Facture    TO 'commercial_africa'@'localhost';
GRANT SELECT, INSERT                 ON africa_business.LigneFacture TO 'commercial_africa'@'localhost';
GRANT SELECT                         ON africa_business.Produit    TO 'commercial_africa'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.Produit        TO 'magasinier_africa'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.MouvementStock TO 'magasinier_africa'@'localhost';
GRANT SELECT                         ON africa_business.Categorie      TO 'magasinier_africa'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.Paiement TO 'comptable_africa'@'localhost';
GRANT SELECT, UPDATE                 ON africa_business.Facture  TO 'comptable_africa'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.Employe TO 'rh_africa'@'localhost';
GRANT SELECT                         ON africa_business.Service TO 'rh_africa'@'localhost';

GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.Fournisseur TO 'achats_africa'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.CommandeFournisseur TO 'achats_africa'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON africa_business.LigneCommandeFournisseur TO 'achats_africa'@'localhost';
GRANT SELECT ON africa_business.Produit TO 'achats_africa'@'localhost';

GRANT SELECT ON africa_business.* TO 'lecteur_africa'@'localhost';

FLUSH PRIVILEGES;

