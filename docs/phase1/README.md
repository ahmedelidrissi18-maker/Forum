# Phase 1 — Analyse (livrables)

Livrables de la Phase 1 du [plan de développement](../PLAN_DEVELOPPEMENT.md), alignés sur le [cahier des charges CDL](../../Cahier_des_Charges_CDL_Forum.md).

## Contenu

| Fichier | Description |
|---------|-------------|
| [01-diagramme-cas-utilisation.md](01-diagramme-cas-utilisation.md) | Cas d'utilisation — acteurs Visiteur et Étudiant connecté |
| [02-diagramme-classes.md](02-diagramme-classes.md) | Diagramme de classes — Etudiant, Question, Categorie, Reponse, Commentaire, Vote |
| [03-diagrammes-sequence.md](03-diagrammes-sequence.md) | Diagrammes de séquence — Connexion ; Poster une question ; Poster une réponse et voter |
| [04-modele-physique-bdd.md](04-modele-physique-bdd.md) | Résumé du modèle physique (tables, contraintes, index) |
| [05-schema-mysql.sql](05-schema-mysql.sql) | Script SQL MySQL 8+ : création des tables + insertion des catégories (modules S1–S4) |

## Utilisation des diagrammes Mermaid

Les diagrammes sont en [Mermaid](https://mermaid.js.org/). Vous pouvez les visualiser :

- Dans GitHub/GitLab (rendu automatique des blocs ` ```mermaid `)
- Dans VS Code avec une extension « Mermaid »
- En ligne : [Mermaid Live Editor](https://mermaid.live/)

## Exécution du script SQL

1. Créer la base et les tables :
   ```bash
   mysql -u root -p < docs/phase1/05-schema-mysql.sql
   ```
2. Ou ouvrir `05-schema-mysql.sql` dans un client MySQL (DBeaver, MySQL Workbench, etc.) et exécuter le script.

La base `forum_cdl` est créée avec toutes les tables et les catégories (modules CDL) pré-remplies.
