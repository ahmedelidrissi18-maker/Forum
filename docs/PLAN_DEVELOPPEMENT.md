# Plan de développement – Plateforme Questions-Réponses CDL

Ce document décrit le plan de développement aligné sur le [Cahier des charges CDL](..\Cahier_des_Charges_CDL_Forum.md) (application web multi-utilisateurs — Filière CDL, Jakarta EE).

---

## Référence au cahier des charges

| Élément | Choix CDC |
|--------|------------|
| **Type d’application** | Plateforme Q&A (questions / réponses / commentaires / votes) |
| **Acteurs** | Visiteur (lecture seule) · Étudiant connecté (accès complet) |
| **Technologie** | Jakarta EE — Servlets, JSP, EJB |
| **Base de données** | MySQL 8+ |
| **Interface** | Bootstrap 5 + CSS personnalisé (vues JSP) |
| **Authentification** | Email + mot de passe, **sessions HTTP** |
| **Serveur** | **Apache Tomcat 10** (ou 11) |
| **Base de données** | **MySQL 8+** |

---

## Vue d’ensemble des phases

Le plan suit le **planning prévisionnel** du cahier des charges et détaille les tâches techniques par phase.

| Phase | Intitulé | Durée CDC | Livrables principaux |
|-------|----------|-----------|----------------------|
| **1** | Analyse | 1 semaine | Diagrammes UML, modèle BDD détaillé, script SQL de création |
| **2** | Base technique | 1 semaine | Projet JEE configuré, MySQL, JPA, authentification (inscription/connexion/session) |
| **3** | Fonctionnel | 2 semaines | CRUD Questions/Réponses/Commentaires, votes, réponse acceptée, recherche, filtres |
| **4** | Interface | 1 semaine | JSP + Bootstrap 5, pages listées dans le CDC, responsive |
| **5** | Tests | 1 semaine | Tests fonctionnels, correction bugs, respect des règles métier |
| **6** | Livraison | 3 jours | Documentation finale, rapport technique (UML), préparation soutenance |

**Durée totale : ~6 semaines** (conforme au CDC).

---

## Phase 1 — Analyse (1 semaine)

### 1.1 Objectifs
- Formaliser le modèle de domaine et les cas d’usage à partir du cahier des charges.
- Produire les livrables demandés : diagrammes UML et schéma BDD.

### 1.2 Tâches
1. **Diagramme de cas d’utilisation**  
   Acteurs : Visiteur, Étudiant connecté. Cas d’usage : s’inscrire, se connecter, poster/consulter/modifier/supprimer question, poster/consulter/modifier/supprimer réponse, commenter question/réponse, voter (like/dislike), marquer réponse acceptée, rechercher, filtrer par catégorie, gérer le profil.
2. **Diagramme de classes**  
   Entités : `Etudiant`, `Question`, `Categorie`, `Reponse`, `Commentaire`, `Vote` avec attributs et associations conformes au § 6.2 du CDC.
3. **Diagrammes de séquence** (au moins 2–3)  
   Ex. : Connexion ; Poster une question ; Poster une réponse et voter.
4. **Modèle physique BDD**  
   Tables `etudiant`, `question`, `categorie`, `reponse`, `commentaire`, `vote` avec types, clés, index.
5. **Script SQL de création**  
   `CREATE TABLE` pour MySQL 8+ (tables principales du CDC).

### 1.3 Règles métier à intégrer (rappel CDC § 9)
- Un étudiant ne vote qu’une fois par question et par réponse (peut changer son vote).
- Seul l’auteur de la question peut marquer une réponse comme acceptée.
- Seul l’auteur peut modifier/supprimer ses contributions.
- Question : une catégorie obligatoire ; titre 10–150 caractères ; description min. 20 caractères.
- Commentaire : max. 500 caractères.
- Email unique ; mot de passe min. 8 caractères.

### 1.4 Livrables
- Diagramme cas d’utilisation.
- Diagramme de classes.
- Diagrammes de séquence.
- Script SQL de création des tables (MySQL).

---

## Phase 2 — Base technique (1 semaine)

### 2.1 Stack à mettre en place
- **Jakarta EE** : Servlets, JSP, EJB (Session Beans) ou classes Service.
- **Persistance** : JPA (Hibernate) + **MySQL 8+** (pilote JDBC MySQL).
- **Authentification** : sessions HTTP (pas de JWT) ; hash BCrypt ou SHA-256 pour les mots de passe.
- **Serveur** : **Apache Tomcat 10** (ou 11). *Note : Tomcat ne fournit pas EJB ; utiliser des classes Service en lieu et place des Session Beans.*

### 2.2 Structure du projet
- Packages recommandés : `controller` (Servlets), `service` ou EJB, `entity` (JPA), `dao` ou repository, `filter` (auth), `util`, `dto` si besoin.
- Configuration : `persistence.xml` (unité JPA, connexion MySQL), et **contexte Tomcat** (`META-INF/context.xml`) pour la DataSource JNDI ou propriétés JDBC directes.

### 2.3 Entités JPA (alignées CDC § 6.2)
- **Etudiant** : id, nom, prenom, email (unique), motDePasse (hash), filiere, semestre, dateInscription.
- **Categorie** : id, nomModule, semestre (S1/S2/S3/S4).
- **Question** : id, titre, description, dateCreation, nbVues, etudiant (ManyToOne), categorie (ManyToOne).
- **Reponse** : id, contenu, dateCreation, estAcceptee, question (ManyToOne), etudiant (ManyToOne).
- **Commentaire** : id, contenu, dateCreation, question (ManyToOne, nullable), reponse (ManyToOne, nullable), etudiant (ManyToOne).
- **Vote** : id, type (LIKE/DISLIKE), etudiant (ManyToOne), question (ManyToOne, nullable), reponse (ManyToOne, nullable) ; contrainte d’unicité (un vote par (etudiant, question) ou (etudiant, reponse)).

### 2.4 Authentification (F01–F03)
- **Inscription (F01)** : Servlet (ou formulaire JSP) → service → création `Etudiant` (Nom, Prénom, Email universitaire, Mot de passe hashé, Filière, Semestre). Validation : email unique, mot de passe ≥ 8 caractères.
- **Connexion (F02)** : Servlet login (email + mot de passe) → vérification → création de session (ex. `session.setAttribute("etudiant", etudiant)`).
- **Déconnexion (F03)** : Servlet qui invalide la session.
- **Filtre d’authentification** : pour les URLs réservées aux connectés (poster question, répondre, voter, etc.), redirection vers la page de connexion si pas de session.

### 2.5 Données de référence — Catégories (CDC § 4)
- Peupler la table `categorie` avec les modules S1 à S4 (Mathématiques, Algorithmique, Architecture Matérielle, etc.) selon la liste du CDC.

### 2.6 Livrables
- Projet Maven configuré (JPA, MySQL, Servlets, JSP, EJB si utilisé).
- `persistence.xml` + datasource MySQL.
- Entités JPA correspondant au schéma CDC.
- Inscription, connexion, déconnexion et filtre de session opérationnels.
- Script SQL exécuté + données de test (catégories, éventuellement 1–2 étudiants).

---

## Phase 3 — Fonctionnel (2 semaines)

Implémentation de toutes les fonctionnalités métier listées dans le CDC (§ 3), sans se concentrer encore sur le design final des pages.

### 3.1 Gestion des questions (F05–F12)
- **F05 — Poster une question** : titre, description, catégorie (obligatoire), tags optionnels. Contrôle : titre 10–150 car., description ≥ 20 car.
- **F06 — Lister les questions** : affichage paginé (10–20 par page), tri par date / votes / activité récente.
- **F07 — Consulter une question** : détail + réponses + commentaires ; incrémenter `nb_vues`.
- **F08 — Modifier une question** : uniquement l’auteur.
- **F09 — Supprimer une question** : uniquement l’auteur (gérer cascade : réponses, commentaires, votes).
- **F10 — Voter sur une question** : Like/Dislike, un seul vote par étudiant (mise à jour si changement).
- **F11 — Rechercher** : par mots-clés dans titre et description.
- **F12 — Filtrer par catégorie** : par module / semestre (S1–S4).

### 3.2 Gestion des réponses (F13–F17)
- **F13 — Poster une réponse** : contenu, liée à une question et à l’étudiant connecté.
- **F14 — Modifier une réponse** : uniquement l’auteur.
- **F15 — Supprimer une réponse** : uniquement l’auteur.
- **F16 — Voter sur une réponse** : Like/Dislike, un vote par étudiant par réponse.
- **F17 — Marquer comme acceptée** : seul l’auteur de la question peut marquer une réponse comme acceptée ; une seule réponse acceptée par question.

### 3.3 Gestion des commentaires (F18–F20)
- **F18 — Commenter une question** : commentaire court (max 500 car.), lié à la question et à l’étudiant.
- **F19 — Commenter une réponse** : idem, lié à la réponse.
- **F20 — Supprimer un commentaire** : uniquement l’auteur.

### 3.4 Implémentation technique
- Servlets (ou une Servlet front-controller) qui délèguent aux services/EJB.
- Services métier : `QuestionService`, `ReponseService`, `CommentaireService`, `VoteService` (avec règles : un vote par (etudiant, question) ou (etudiant, reponse)).
- DAO/Repository JPA pour chaque entité.
- Validation des contraintes (longueurs, unicité email, auteur pour modification/suppression).

### 3.5 Livrables
- CRUD questions, réponses, commentaires fonctionnel.
- Système de votes (questions et réponses) avec règle “un vote par utilisateur”.
- Réponse acceptée (un seul flag par question).
- Recherche et filtrage par catégorie.
- Pagination (10–20 questions par page).

---

## Phase 4 — Interface (1 semaine)

### 4.1 Pages à réaliser (CDC § 7)
- **Page d’accueil** : liste des questions récentes, barre de recherche, filtres par catégorie/semestre.
- **Page Inscription** : formulaire (Nom, Prénom, Email, Mot de passe, Filière, Semestre) avec validation.
- **Page Connexion** : formulaire Email + Mot de passe.
- **Page Question (détail)** : question + réponses (tri par votes) + commentaires + formulaire réponse (si connecté).
- **Page Poster une question** : formulaire Titre, Description (éditeur de texte si possible), Catégorie, Tags.
- **Page Profil étudiant** : infos personnelles + historique questions posées et réponses données.
- **Page Résultats de recherche** : questions correspondant aux mots-clés (avec filtres).

### 4.2 Contraintes d’interface (CDC § 5)
- **Bootstrap 5** + CSS personnalisé.
- **Responsive** : desktop, tablette, mobile.
- **Performance** : temps de chargement < 2 s, pagination 10–20 questions/page.
- **Compatibilité** : Chrome, Firefox, Edge, Safari.

### 4.3 Actions
- Créer les JSP pour chaque page, en réutilisant en-tête/pied de page et composants communs.
- Intégrer les Servlets existantes (redirections, attributs de requête/session pour affichage).
- Vérifier que visiteur ne voit pas les boutons “Poster”, “Répondre”, “Voter” (ou redirection vers connexion).
- Afficher clairement la réponse acceptée (ex. badge “Acceptée”) et le tri des réponses par votes.

### 4.4 Livrables
- Toutes les pages listées dans le CDC, en JSP + Bootstrap 5.
- Interface responsive et cohérente.
- Respect des droits (visiteur vs connecté).

---

## Phase 5 — Tests (1 semaine)

### 5.1 Tests fonctionnels
- Parcours complets : inscription → connexion → poster question → poster réponse → voter → marquer réponse acceptée → commenter → modifier/supprimer (en tant qu’auteur).
- Visiteur : consultation, recherche, filtres ; pas d’accès aux actions réservées.
- Contraintes : titre/description/commentaire (longueurs), email unique, un vote par question/réponse.

### 5.2 Sécurité et robustesse (CDC § 5)
- Vérifier hash des mots de passe (BCrypt ou SHA-256).
- Protection contre les injections SQL (requêtes paramétrées / JPA).
- Vérifier gestion de session (déconnexion, expiration).

### 5.3 Correction et optimisation
- Corriger les bugs identifiés.
- Vérifier pagination et temps de chargement (< 2 s si possible).
- Vérifier architecture MVC : séparation Présentation (JSP) / Contrôleur (Servlets) / Métier (EJB ou Services) / Données (JPA).

### 5.4 Livrables
- Scénarios de test exécutés et documentés (liste de vérification ou rapport court).
- Bugs critiques corrigés.
- Code commenté et maintenable.

---

## Phase 6 — Livraison (3 jours)

### 6.1 Documentation (CDC § 10)
- **Rapport technique** : rappel du CDC, architecture (MVC, stack), diagrammes UML (cas d’utilisation, classe, séquence).
- **Base de données** : script SQL de création des tables + jeu de données de test (étudiants, catégories, questions, réponses, commentaires, votes).
- **README** : prérequis (Java, Maven, MySQL, serveur), configuration datasource, commandes de build et déploiement du WAR.

### 6.2 Code et déploiement
- Projet complet, build Maven → WAR déployable sur **Apache Tomcat 10** ; base **MySQL 8+**.
- Vérification du déploiement sur serveur local.

### 6.3 Soutenance
- Préparation de la démonstration : scénarios clés (inscription, connexion, poster question, répondre, voter, réponse acceptée, recherche, filtres, profil).
- Support de présentation (slides) si demandé.

### 6.4 Livrables finaux
- Code source complet (WAR).
- Script SQL + données de test.
- Documentation (rapport technique avec UML, README).
- Application déployée et prête pour la démonstration.

---

## Ordre d’exécution et dépendances

```
Phase 1 (Analyse : UML, BDD, script SQL)
    ↓
Phase 2 (Base : projet JEE, MySQL, JPA, auth session)
    ↓
Phase 3 (Fonctionnel : questions, réponses, commentaires, votes, recherche, filtres)
    ↓
Phase 4 (Interface : JSP + Bootstrap 5, toutes les pages)
    ↓
Phase 5 (Tests et corrections)
    ↓
Phase 6 (Documentation et livraison)
```

---

## Récapitulatif des livrables (conforme CDC § 10)

| Livrable | Description |
|----------|-------------|
| **Code source** | Projet Jakarta EE complet (Servlets, JSP, EJB/Services, JPA), WAR déployable |
| **Base de données** | Script SQL de création des tables MySQL + données de test |
| **Documentation** | Rapport technique : diagrammes UML (cas d’utilisation, classe, séquence) |
| **Présentation** | Soutenance avec démonstration de l’application |

---

## Différences par rapport à un “forum classique”

Ce projet est une **plateforme Questions-Réponses** (type Stack Overflow), et non un forum à sujets/messages :

- **Questions** et **réponses** (avec possibilité de marquer une réponse comme acceptée).
- **Commentaires** sur les questions et sur les réponses (courts, max 500 car.).
- **Votes** Like/Dislike sur questions et réponses (un par étudiant).
- **Catégories** = modules de la Filière CDL (S1–S4), prédéfinis.
- **Un seul type d’acteur métier** : l’étudiant (visiteur ou connecté) — pas de rôles modérateur/administrateur dans le CDC.
- **Interface** : JSP + Bootstrap 5 (rendu serveur), pas d’API REST ni front séparé.
- **Authentification** : sessions HTTP (email + mot de passe), pas de JWT.

*Ce plan a été mis à jour pour être aligné sur le cahier des charges CDL (Cahier_des_Charges_CDL_Forum.md).*
