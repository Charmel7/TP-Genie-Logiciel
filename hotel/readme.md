# Gestion des réservations d'hôtel

## MCD

- CLIENT — EFFECTUER — RESERVATION : CLIENT (1,1), RESERVATION (0,1).
- CHAMBRE — CONCERNER — RESERVATION : CHAMBRE (1,1), RESERVATION (0,n).

## Fichiers

- `lmd.md` : schéma logique.
- `mysql.sql` : schéma physique MySQL.

Exécution : `mysql -u root -p < mysql.sql`

## Bonus — chambres libres aujourd'hui

```sql
SELECT c.*
FROM Chambre c
WHERE NOT EXISTS (
  SELECT 1
  FROM Reservation r
  WHERE r.id_chambre = c.id_chambre
    AND CURDATE() BETWEEN r.date_debut AND r.date_fin
);
```