# Phase 1 — Modèle physique BDD

Schéma relationnel pour MySQL 8+. Référence : CDC § 6.2 et § 9.

## Tables

| Table        | Rôle |
|-------------|------|
| `etudiant`  | Comptes étudiants (nom, prénom, email, mot de passe hashé, filière, semestre) |
| `categorie` | Modules CDL par semestre (S1–S4) |
| `question`  | Questions posées (titre, description, auteur, catégorie, nb_vues) |
| `reponse`   | Réponses à une question (contenu, auteur, est_acceptee) |
| `commentaire` | Commentaires sur une question ou une réponse |
| `vote`      | Vote LIKE/DISLIKE sur une question ou une réponse (un par étudiant) |

## Contraintes métier (CDC § 9)

- `etudiant.email` : UNIQUE
- `question` : titre 10–150 caractères, description min. 20 caractères
- `commentaire.contenu` : max. 500 caractères
- Unicité du vote : un enregistrement par (etudiant_id, question_id) ou (etudiant_id, reponse_id)

## Index recommandés

- `question(categorie_id)`, `question(date_creation)`, `question(etudiant_id)`
- `reponse(question_id)`, `reponse(etudiant_id)`
- `commentaire(question_id)`, `commentaire(reponse_id)`, `commentaire(etudiant_id)`
- `vote(etudiant_id, question_id)` et `vote(etudiant_id, reponse_id)` (pour unicité + recherche)

Voir le script SQL `05-schema-mysql.sql` pour la définition complète.
