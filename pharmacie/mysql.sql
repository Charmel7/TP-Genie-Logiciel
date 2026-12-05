CREATE DATABASE IF NOT EXISTS pharmacie;
USE pharmacie;

CREATE TABLE fournisseur (
  id_four        VARCHAR(10) PRIMARY KEY,
  nom_fournisseur VARCHAR(100) NOT NULL,
  adresse        VARCHAR(150),
  telephone      VARCHAR(20),
  email          VARCHAR(80)
);

CREATE TABLE medicament (
  code_medic      VARCHAR(20) PRIMARY KEY,
  denomination    VARCHAR(100) NOT NULL,
  forme           VARCHAR(30),
  dose_mg         INT,
  prix_achat      DECIMAL(10,2),
  prix_vente      DECIMAL(10,2),
  qte_stock       INT DEFAULT 0,
  date_expiration DATE
);

CREATE TABLE achat (
  num_achat     INT AUTO_INCREMENT PRIMARY KEY,
  date_achat    DATE NOT NULL,
  montant_total DECIMAL(12,2),
  mode_paiement VARCHAR(30),
  id_four       VARCHAR(10) NOT NULL,
  FOREIGN KEY (id_four) REFERENCES fournisseur(id_four)
);

CREATE TABLE detail_achat (
  num_achat     INT,
  code_medic    VARCHAR(20),
  quantite      INT NOT NULL,
  prix_unitaire DECIMAL(10,2),
  PRIMARY KEY (num_achat, code_medic),
  FOREIGN KEY (num_achat) REFERENCES achat(num_achat),
  FOREIGN KEY (code_medic) REFERENCES medicament(code_medic)
);

INSERT INTO fournisseur (id_four, nom_fournisseur, adresse, telephone, email) VALUES

('FR01', 'UBPHAR S.A.', 'Carré N° 646 GBEDIGA II, Cotonou', '+229 21 30 38 89', 'courrier@ubphar.com'),
('FR02', 'LABOREX BÉNIN', 'Lot 26 ZI Akpakpa, 08 BP 0931, Cotonou', '00 229 01 995 96 87 58', 'gtohoyessou@laborex-healthcare.com');


INSERT INTO medicament VALUES
('M001','Amoxicilline','Comprime',500,1200,2000,150,'2026-12-31'),
('M002','Paracetamol','Comprime',500,300,600,500,'2027-06-30'),
('M003','Betadine','Solution',10,2500,4000,80,'2026-09-30');

INSERT INTO achat (date_achat,montant_total,mode_paiement,id_four) VALUES
('2025-01-10',360000,'Virement','FR01'),
('2025-02-05',250000,'Especes','FR02');

INSERT INTO detail_achat VALUES
(1,'M001',100,1200),
(1,'M002',800,300),
(2,'M003',100,2500);