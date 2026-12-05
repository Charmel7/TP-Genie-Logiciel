CREATE DATABASE IF NOT EXISTS hotel;
USE hotel;

CREATE TABLE Client (
  id_client INT AUTO_INCREMENT PRIMARY KEY,
  nom       VARCHAR(50) NOT NULL,
  prenom    VARCHAR(50) NOT NULL
);

CREATE TABLE Chambre (
  id_chambre   INT AUTO_INCREMENT PRIMARY KEY,
  numero       VARCHAR(10) NOT NULL,
  type_chambre VARCHAR(50) NOT NULL,
  prix         DECIMAL(10,2) NOT NULL
);

CREATE TABLE Reservation (
  id_reservation INT AUTO_INCREMENT PRIMARY KEY,
  date_debut     DATE NOT NULL,
  date_fin       DATE NOT NULL,
  id_client      INT NOT NULL UNIQUE,
  id_chambre     INT NOT NULL,
  FOREIGN KEY (id_client) REFERENCES Client(id_client),
  FOREIGN KEY (id_chambre) REFERENCES Chambre(id_chambre)
);
