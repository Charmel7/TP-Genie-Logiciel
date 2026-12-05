-- Création du schéma MySQL. Exécuter une seule fois sur une base de test vide.
-- Démonstration : exécuter une seule fois sur une base de test vide.
-- DROP DATABASE IF EXISTS africa_business; -- destructif : décommenter uniquement pour réinitialiser une base de test.
CREATE DATABASE IF NOT EXISTS africa_business CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE africa_business;

CREATE TABLE Service (
  idService INT AUTO_INCREMENT PRIMARY KEY,
  libelle   VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Employe (
  idEmploye INT AUTO_INCREMENT PRIMARY KEY,
  nom       VARCHAR(80)  NOT NULL,
  prenoms   VARCHAR(120) NOT NULL,
  adresse   VARCHAR(200),
  telephone VARCHAR(20),
  email     VARCHAR(120) UNIQUE,
  fonction  VARCHAR(80)  NOT NULL,
  idService INT NOT NULL,
  FOREIGN KEY (idService) REFERENCES Service(idService)
) ENGINE=InnoDB;

CREATE TABLE Role (
  idRole  INT AUTO_INCREMENT PRIMARY KEY,
  libelle VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Privilege (
  idPrivilege INT AUTO_INCREMENT PRIMARY KEY,
  libelle     VARCHAR(60) NOT NULL,
  ressource   VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE RolePrivilege (
  idRole      INT NOT NULL,
  idPrivilege INT NOT NULL,
  PRIMARY KEY (idRole, idPrivilege),
  FOREIGN KEY (idRole)      REFERENCES Role(idRole),
  FOREIGN KEY (idPrivilege) REFERENCES Privilege(idPrivilege)
) ENGINE=InnoDB;

CREATE TABLE Utilisateur (
  idUtilisateur INT AUTO_INCREMENT PRIMARY KEY,
  login      VARCHAR(50)  NOT NULL UNIQUE,
  motDePasse VARCHAR(255) NOT NULL,
  actif      BOOLEAN NOT NULL DEFAULT TRUE,
  idEmploye  INT NOT NULL UNIQUE,
  idRole     INT NOT NULL,
  FOREIGN KEY (idEmploye) REFERENCES Employe(idEmploye),
  FOREIGN KEY (idRole)    REFERENCES Role(idRole)
) ENGINE=InnoDB;

CREATE TABLE Client (
  idClient        INT AUTO_INCREMENT PRIMARY KEY,
  nom             VARCHAR(80)  NOT NULL,
  prenoms         VARCHAR(120) NOT NULL,
  adresse         VARCHAR(200),
  telephone       VARCHAR(20),
  email           VARCHAR(120),
  dateInscription DATE NOT NULL DEFAULT (CURRENT_DATE)
) ENGINE=InnoDB;

CREATE TABLE Fournisseur (
  idFournisseur INT AUTO_INCREMENT PRIMARY KEY,
  raisonSociale VARCHAR(120) NOT NULL,
  adresse       VARCHAR(200),
  telephone     VARCHAR(20),
  email         VARCHAR(120)
) ENGINE=InnoDB;

CREATE TABLE Categorie (
  idCategorie INT AUTO_INCREMENT PRIMARY KEY,
  libelle     VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Produit (
  idProduit     INT AUTO_INCREMENT PRIMARY KEY,
  reference     VARCHAR(30)  NOT NULL UNIQUE,
  designation   VARCHAR(150) NOT NULL,
  prixVente     DECIMAL(12,2) NOT NULL CHECK (prixVente >= 0),
  quantiteStock INT NOT NULL DEFAULT 0 CHECK (quantiteStock >= 0),
  seuilAlerte   INT NOT NULL DEFAULT 5,
  idCategorie   INT NOT NULL,
  FOREIGN KEY (idCategorie) REFERENCES Categorie(idCategorie)
) ENGINE=InnoDB;

CREATE TABLE MouvementStock (
  idMouvement   INT AUTO_INCREMENT PRIMARY KEY,
  type          ENUM('ENTREE','SORTIE') NOT NULL,
  quantite      INT NOT NULL CHECK (quantite > 0),
  dateMouvement DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  idProduit     INT NOT NULL,
  FOREIGN KEY (idProduit) REFERENCES Produit(idProduit)
) ENGINE=InnoDB;

CREATE TABLE Vente (
  idVente      INT AUTO_INCREMENT PRIMARY KEY,
  dateVente    DATE NOT NULL,
  montantTotal DECIMAL(14,2) NOT NULL DEFAULT 0,
  idClient     INT NOT NULL,
  idCommercial INT NOT NULL,
  FOREIGN KEY (idClient)     REFERENCES Client(idClient),
  FOREIGN KEY (idCommercial) REFERENCES Employe(idEmploye)
) ENGINE=InnoDB;

CREATE TABLE LigneVente (
  idLigneVente INT AUTO_INCREMENT PRIMARY KEY,
  quantite     INT NOT NULL CHECK (quantite > 0),
  prixUnitaire DECIMAL(12,2) NOT NULL,
  idVente      INT NOT NULL,
  idProduit    INT NOT NULL,
  FOREIGN KEY (idVente)   REFERENCES Vente(idVente) ON DELETE CASCADE,
  FOREIGN KEY (idProduit) REFERENCES Produit(idProduit)
) ENGINE=InnoDB;

CREATE TABLE Facture (
  idFacture     INT AUTO_INCREMENT PRIMARY KEY,
  numeroFacture VARCHAR(30) NOT NULL UNIQUE,
  dateFacture   DATE NOT NULL,
  montantTotal  DECIMAL(14,2) NOT NULL,
  statut        ENUM('IMPAYEE','PARTIELLE','PAYEE') NOT NULL DEFAULT 'IMPAYEE',
  idVente       INT NOT NULL UNIQUE,
  FOREIGN KEY (idVente) REFERENCES Vente(idVente)
) ENGINE=InnoDB;

CREATE TABLE LigneFacture (
  idLigneFacture INT AUTO_INCREMENT PRIMARY KEY,
  quantite       INT NOT NULL,
  prixUnitaire   DECIMAL(12,2) NOT NULL,
  idFacture      INT NOT NULL,
  idProduit      INT NOT NULL,
  FOREIGN KEY (idFacture) REFERENCES Facture(idFacture) ON DELETE CASCADE,
  FOREIGN KEY (idProduit) REFERENCES Produit(idProduit)
) ENGINE=InnoDB;

CREATE TABLE Paiement (
  idPaiement   INT AUTO_INCREMENT PRIMARY KEY,
  datePaiement DATE NOT NULL,
  montant      DECIMAL(14,2) NOT NULL CHECK (montant > 0),
  modePaiement ENUM('ESPECES','CHEQUE','VIREMENT','MOBILE_MONEY') NOT NULL,
  idFacture    INT NOT NULL,
  FOREIGN KEY (idFacture) REFERENCES Facture(idFacture)
) ENGINE=InnoDB;

CREATE TABLE CommandeFournisseur (
  idCommande          INT AUTO_INCREMENT PRIMARY KEY,
  dateCommande        DATE NOT NULL,
  statut              ENUM('EN_COURS','RECUE','ANNULEE') NOT NULL DEFAULT 'EN_COURS',
  montantTotal        DECIMAL(14,2) NOT NULL DEFAULT 0,
  idFournisseur       INT NOT NULL,
  idResponsableAchats INT NOT NULL,
  FOREIGN KEY (idFournisseur)       REFERENCES Fournisseur(idFournisseur),
  FOREIGN KEY (idResponsableAchats) REFERENCES Employe(idEmploye)
) ENGINE=InnoDB;

CREATE TABLE LigneCommandeFournisseur (
  idLigneCommande INT AUTO_INCREMENT PRIMARY KEY,
  quantite        INT NOT NULL CHECK (quantite > 0),
  prixAchat       DECIMAL(12,2) NOT NULL,
  idCommande      INT NOT NULL,
  idProduit       INT NOT NULL,
  FOREIGN KEY (idCommande) REFERENCES CommandeFournisseur(idCommande) ON DELETE CASCADE,
  FOREIGN KEY (idProduit)  REFERENCES Produit(idProduit)
) ENGINE=InnoDB;

