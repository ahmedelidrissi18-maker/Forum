# Phase 1 — Diagramme de cas d'utilisation

Plateforme Questions-Réponses CDL. Référence : [Cahier des charges](../../Cahier_des_Charges_CDL_Forum.md).

## Acteurs

| Acteur | Description |
|--------|-------------|
| **Visiteur** | Étudiant non authentifié — consultation en lecture seule |
| **Étudiant connecté** | Étudiant authentifié (email + mot de passe) — accès complet |

## Diagramme (Mermaid)

```mermaid
flowchart LR
    subgraph Acteurs
        V[Visiteur]
        E[Étudiant connecté]
    end

    subgraph Authentification
        UC1[S'inscrire]
        UC2[Se connecter]
        UC3[Se déconnecter]
    end

    subgraph Questions
        UC4[Consulter les questions]
        UC5[Poster une question]
        UC6[Consulter une question]
        UC7[Modifier sa question]
        UC8[Supprimer sa question]
        UC9[Voter sur une question]
        UC10[Rechercher des questions]
        UC11[Filtrer par catégorie]
    end

    subgraph Réponses
        UC12[Poster une réponse]
        UC13[Modifier sa réponse]
        UC14[Supprimer sa réponse]
        UC15[Voter sur une réponse]
        UC16[Marquer réponse acceptée]
    end

    subgraph Commentaires
        UC17[Commenter une question]
        UC18[Commenter une réponse]
        UC19[Supprimer son commentaire]
    end

    subgraph Profil
        UC20[Consulter / Modifier son profil]
    end

    V --> UC1
    V --> UC2
    V --> UC4
    V --> UC6
    V --> UC10
    V --> UC11

    E --> UC3
    E --> UC5
    E --> UC7
    E --> UC8
    E --> UC9
    E --> UC12
    E --> UC13
    E --> UC14
    E --> UC15
    E --> UC16
    E --> UC17
    E --> UC18
    E --> UC19
    E --> UC20
    E --> UC4
    E --> UC6
    E --> UC10
    E --> UC11
```

## Légende

- **Visiteur** : peut consulter la liste et le détail des questions, rechercher, filtrer par catégorie, s'inscrire et se connecter.
- **Étudiant connecté** : en plus, peut poster/modifier/supprimer ses questions et réponses, commenter, voter (like/dislike), marquer une réponse comme acceptée (auteur de la question), gérer son profil.

## Correspondance avec le CDC

| ID CDC | Cas d'usage |
|--------|--------------|
| F01 | S'inscrire |
| F02 | Se connecter |
| F03 | Se déconnecter |
| F04 | Consulter / Modifier son profil |
| F05 | Poster une question |
| F06 | Consulter les questions (liste) |
| F07 | Consulter une question (détail) |
| F08 | Modifier sa question |
| F09 | Supprimer sa question |
| F10 | Voter sur une question |
| F11 | Rechercher des questions |
| F12 | Filtrer par catégorie |
| F13–F17 | Réponses (poster, modifier, supprimer, voter, marquer acceptée) |
| F18–F20 | Commentaires (question, réponse, supprimer) |
