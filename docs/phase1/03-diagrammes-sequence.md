# Phase 1 — Diagrammes de séquence

Trois cas principaux — Plateforme Questions-Réponses CDL.

---

## 1. Connexion (F02)

```mermaid
sequenceDiagram
    participant U as Utilisateur
    participant S as Servlet Login
    participant Srv as AuthService
    participant DAO as EtudiantDAO
    participant DB as MySQL

    U->>S: POST (email, mot de passe)
    S->>Srv: authentifier(email, motDePasse)
    Srv->>DAO: findByEmail(email)
    DAO->>DB: SELECT * FROM etudiant WHERE email = ?
    DB-->>DAO: etudiant
    DAO-->>Srv: etudiant
    Srv->>Srv: vérifier mot de passe (BCrypt)
    alt mot de passe valide
        Srv-->>S: etudiant
        S->>S: session.setAttribute("etudiant", etudiant)
        S-->>U: redirect (accueil)
    else mot de passe invalide
        Srv-->>S: null
        S-->>U: page login + message erreur
    end
```

---

## 2. Poster une question (F05)

```mermaid
sequenceDiagram
    participant U as Étudiant connecté
    participant S as Servlet Question
    participant Srv as QuestionService
    participant DAO as QuestionDAO
    participant DB as MySQL

    U->>S: POST (titre, description, categorie_id, tags?)
    S->>S: vérifier session
    S->>Srv: creerQuestion(etudiantId, titre, description, categorieId, tags)
    Srv->>Srv: valider (titre 10-150 car., description ≥ 20 car.)
    Srv->>DAO: save(question)
    DAO->>DB: INSERT INTO question (...)
    DB-->>DAO: ok
    DAO-->>Srv: question
    Srv-->>S: question
    S-->>U: redirect (détail question)
```

---

## 3. Poster une réponse et voter (F13, F16)

```mermaid
sequenceDiagram
    participant U as Étudiant connecté
    participant S as Servlet Reponse
    participant SrvR as ReponseService
    participant SrvV as VoteService
    participant DAO as ReponseDAO / VoteDAO
    participant DB as MySQL

    U->>S: POST (question_id, contenu)
    S->>SrvR: creerReponse(etudiantId, questionId, contenu)
    SrvR->>DAO: save(reponse)
    DAO->>DB: INSERT INTO reponse (...)
    DB-->>DAO: ok
    SrvR-->>S: reponse
    S-->>U: redirect (page question)

    U->>S: POST vote (reponse_id, type LIKE)
    S->>SrvV: voterReponse(etudiantId, reponseId, type)
    SrvV->>DAO: findVote(etudiantId, reponseId)
    alt vote existant
        SrvV->>DAO: update(vote)
    else nouveau vote
        SrvV->>DAO: save(vote)
    end
    DAO->>DB: INSERT/UPDATE vote
    DB-->>DAO: ok
    SrvV-->>S: ok
    S-->>U: redirect (page question)
```
