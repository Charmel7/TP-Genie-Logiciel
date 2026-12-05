-- Les 10 requêtes demandées dans l'exercice.
USE africa_business;

-- 1. Les 5 produits les plus vendus
SELECT p.reference, p.designation, SUM(lv.quantite) AS quantite_vendue
FROM Produit p JOIN LigneVente lv ON lv.idProduit = p.idProduit
GROUP BY p.idProduit, p.reference, p.designation
ORDER BY quantite_vendue DESC
LIMIT 5;

-- 2. Clients ayant effectue moins de 3 achats
SELECT c.idClient, c.nom, c.prenoms, COUNT(v.idVente) AS nb_achats
FROM Client c LEFT JOIN Vente v ON v.idClient = c.idClient
GROUP BY c.idClient, c.nom, c.prenoms
HAVING COUNT(v.idVente) < 3;

-- 3. Montant total des ventes par commercial
SELECT e.idEmploye, e.nom, e.prenoms, COUNT(v.idVente) AS nb_ventes,
       SUM(v.montantTotal) AS montant_total
FROM Employe e JOIN Vente v ON v.idCommercial = e.idEmploye
GROUP BY e.idEmploye, e.nom, e.prenoms;

-- 4. Fournisseurs de l'entreprise
SELECT idFournisseur, raisonSociale, adresse, telephone, email
FROM Fournisseur ORDER BY raisonSociale;

-- 5. Produits jamais vendus
SELECT p.reference, p.designation, p.quantiteStock
FROM Produit p LEFT JOIN LigneVente lv ON lv.idProduit = p.idProduit
WHERE lv.idLigneVente IS NULL;

-- 6. Factures impayees ou partiellement payees
SELECT f.numeroFacture, c.nom, c.prenoms, f.montantTotal,
       COALESCE(SUM(pa.montant),0) AS deja_paye,
       f.montantTotal - COALESCE(SUM(pa.montant),0) AS reste_a_payer
FROM Facture f
JOIN Vente v   ON v.idVente  = f.idVente
JOIN Client c  ON c.idClient = v.idClient
LEFT JOIN Paiement pa ON pa.idFacture = f.idFacture
GROUP BY f.idFacture, f.numeroFacture, c.nom, c.prenoms, f.montantTotal
HAVING COALESCE(SUM(pa.montant),0) < f.montantTotal;

-- 7. Montant total des paiements recus
SELECT COALESCE(SUM(montant),0) AS total_paiements FROM Paiement;

-- 8. Ventes realisees entre deux dates
SET @date_debut = '2026-10-01';
SET @date_fin = '2026-10-31';
SELECT v.idVente, v.dateVente, c.nom AS client, e.nom AS commercial, v.montantTotal
FROM Vente v
JOIN Client c  ON c.idClient   = v.idClient
JOIN Employe e ON e.idEmploye  = v.idCommercial
WHERE v.dateVente BETWEEN @date_debut AND @date_fin
ORDER BY v.dateVente;

-- 9. Meilleur client selon le montant total de ses achats
SELECT c.idClient, c.nom, c.prenoms, SUM(v.montantTotal) AS total_achats
FROM Client c JOIN Vente v ON v.idClient = c.idClient
GROUP BY c.idClient, c.nom, c.prenoms
ORDER BY total_achats DESC
LIMIT 1;

-- 10. Chiffre d'affaires de chaque commercial (calcule sur les lignes)
SELECT e.idEmploye, e.nom, e.prenoms,
       SUM(lv.quantite * lv.prixUnitaire) AS chiffre_affaires
FROM Employe e
JOIN Vente v ON v.idCommercial = e.idEmploye
JOIN LigneVente lv ON lv.idVente = v.idVente
GROUP BY e.idEmploye, e.nom, e.prenoms
ORDER BY chiffre_affaires DESC;

