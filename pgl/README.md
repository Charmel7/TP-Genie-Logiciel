# Africa Business — dossier de remise

Ce dépôt rassemble les livrables du projet de gestion intégré d’AFRICA BUSINESS SARL. Le point d’entrée attendu pour la remise est le lien GitHub vers ce dossier complet.

## Livrables couverts

- **Analyse fonctionnelle** : contexte, problèmes et conséquences, objectifs, acteurs, informations, opérations, rapports et interactions.
- **Dossier UML** : cas d’utilisation, classes et opérations principales, séquence d’une vente, activités d’approvisionnement, paiement et commande fournisseur, composants et déploiement. Les diagrammes sont consultables dans [diagrammes/README.md](diagrammes/README.md) et sur Miro.
- **Base MySQL** : schéma avec clés et relations, jeu de données de démonstration, dix requêtes exigées, utilisateurs et privilèges.
- **Administration** : scripts Bash de sauvegarde et de restauration sur une base de test.

## Fichiers

- `rapport-africa-business.tex` : source LaTeX du rapport.
- `logos/` : logos utilisés en couverture.
- `sql/00_schema.sql` : création du schéma et des tables.
- `sql/01_donnees_test.sql` : données de démonstration.
- `sql/02_requetes_gestion.sql` : les dix requêtes de l’exercice.
- `sql/03_comptes_privileges.sql` : comptes MySQL et droits par rôle.
- `scripts/` : sauvegarde et restauration de test (Bash, Git Bash ou WSL).
- `diagrammes/README.md` : accès direct aux diagrammes Miro.

## Compiler le rapport

Ouvrir `rapport-africa-business.tex` avec TeXworks ou un autre éditeur LaTeX et compiler avec **pdfLaTeX**. Les logos doivent rester dans `logos/` ; si l’éditeur ne les trouve pas, copier les deux JPG à côté du `.tex` ou ajuster `\graphicspath`/les chemins `\includegraphics`. Faire deux passes pour actualiser la table des matières. Ajouter ensuite le PDF généré au dépôt sous `rapport-africa-business.pdf` avant la remise.

Le PDF actuellement présent dans le dossier de travail n’est pas copié ici, car il précède les dernières corrections. Il ne faut pas le pousser comme version finale.

## Ordre d’exécution SQL

1. Créer un serveur/base de test MySQL puis exécuter `sql/00_schema.sql` une seule fois sur une base vide.
2. Exécuter `sql/01_donnees_test.sql` pour charger les données fictives.
3. Consulter `sql/02_requetes_gestion.sql` pour lancer les dix états.
4. Dans `sql/03_comptes_privileges.sql`, remplacer chaque valeur `REMPLACER_PAR_...` par un secret unique avant exécution. Le script est un modèle : ne pas réutiliser un mot de passe de démonstration en production.
5. Sous Bash, définir `MYSQL_USER`, puis lancer `scripts/backup_database.sh`. Pour restaurer, définir aussi `BACKUP_FILE` et lancer `scripts/restore_test_database.sh` ; le script utilise la base `africa_business_test` par défaut.

Les scripts de schéma et de données sont destinés à une base de démonstration. Ne jamais lancer d’essai sur une base réelle.

## Remise GitHub

Pousser le dossier entier, puis communiquer au professeur l’URL du dépôt. Avant le push, vérifier que le dépôt contient le PDF fraîchement compilé et que les liens Miro sont accessibles. Aucun screenshot n’est requis par l’énoncé.
