# Phase 1 — Diagramme de classes

Modèle du domaine — Plateforme Questions-Réponses CDL. Aligné sur le CDC § 6.2.

## Diagramme (Mermaid)

```mermaid
classDiagram
    class Etudiant {
        +Long id
        +String nom
        +String prenom
        +String email
        +String motDePasse
        +String filiere
        +String semestre
        +LocalDateTime dateInscription
    }

    class Categorie {
        +Long id
        +String nomModule
        +String semestre
    }

    class Question {
        +Long id
        +String titre
        +String description
        +LocalDateTime dateCreation
        +Integer nbVues
    }

    class Reponse {
        +Long id
        +String contenu
        +LocalDateTime dateCreation
        +Boolean estAcceptee
    }

    class Commentaire {
        +Long id
        +String contenu
        +LocalDateTime dateCreation
    }

    class Vote {
        +Long id
        +String type
    }

    Etudiant "1" --> "*" Question : pose
    Etudiant "1" --> "*" Reponse : rédige
    Etudiant "1" --> "*" Commentaire : rédige
    Etudiant "1" --> "*" Vote : émet

    Categorie "1" --> "*" Question : contient

    Question "1" --> "*" Reponse : a
    Question "1" --> "*" Commentaire : reçoit
    Question "0..*" <-- "*" Vote : sur question

    Reponse "1" --> "*" Commentaire : reçoit
    Reponse "0..*" <-- "*" Vote : sur réponse
```

## Tables et champs (rappel CDC § 6.2)

| Classe      | Table BDD   | Champs principaux |
|-------------|-------------|--------------------|
| Etudiant    | `etudiant`  | id, nom, prenom, email, mot_de_passe, filiere, semestre, date_inscription |
| Categorie   | `categorie` | id, nom_module, semestre (S1/S2/S3/S4) |
| Question    | `question`  | id, titre, description, date_creation, nb_vues, etudiant_id, categorie_id |
| Reponse     | `reponse`   | id, contenu, date_creation, est_acceptee, question_id, etudiant_id |
| Commentaire | `commentaire` | id, contenu, date_creation, question_id (nullable), reponse_id (nullable), etudiant_id |
| Vote        | `vote`      | id, type (LIKE/DISLIKE), etudiant_id, question_id (nullable), reponse_id (nullable) |

## Règles métier (CDC § 9)

- Un vote par (etudiant, question) ou (etudiant, reponse) — unicité.
- Titre question : 10–150 caractères ; description : min. 20 caractères.
- Commentaire : max. 500 caractères.
- Email unique ; mot de passe min. 8 caractères.
