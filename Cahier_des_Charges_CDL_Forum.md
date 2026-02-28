# CAHIER DES CHARGES
## Application Web Multi-Utilisateurs
### Plateforme de Questions-Réponses — Filière CDL

---

| Champ              | Détail                                       |
|--------------------|----------------------------------------------|
| **Technologie**    | Jakarta EE (JEE) — Servlets / JSP / EJB      |
| **Base de données**| MySQL                                        |
| **Interface**      | Bootstrap 5 + CSS personnalisé               |
| **Authentification**| Email + Mot de passe                        |
| **Contexte**       | Projet de module — Cours Jakarta EE          |
| **Date de rédaction** | 21 février 2026                           |

---

## 1. Présentation du Projet

### 1.1 Contexte

Dans le cadre du cours Jakarta EE de la Filière CDL, il est demandé de concevoir et développer une application web multi-utilisateurs. Ce projet s'inscrit dans l'objectif pédagogique d'appliquer les concepts fondamentaux de Jakarta EE (anciennement Java EE) dans un contexte réel et concret.

### 1.2 Description générale

L'application à développer est une plateforme collaborative de type forum académique, permettant aux étudiants de l'université de :

- Poser des questions relatives à leurs modules d'enseignement
- Répondre aux questions de leurs camarades
- Commenter les réponses publiées
- Voter (like/dislike) sur les questions et réponses
- Rechercher des questions par mots-clés
- Filtrer le contenu par catégorie (module/semestre)

### 1.3 Objectifs pédagogiques

- Maîtriser l'architecture MVC avec Jakarta EE (Servlets, JSP, EJB)
- Manipuler une base de données relationnelle MySQL via JPA/JDBC
- Implémenter un système d'authentification sécurisé (sessions HTTP)
- Concevoir une interface utilisateur responsive avec Bootstrap 5
- Appliquer les bonnes pratiques de développement web côté serveur

---

## 2. Acteurs du Système

L'application comporte un seul type d'acteur principal, à savoir l'**Étudiant**, avec deux états distincts selon son authentification :

| Acteur | Description | Accès |
|---|---|---|
| **Visiteur** (non connecté) | Étudiant non authentifié | Consultation des questions (lecture seule) |
| **Étudiant connecté** | Étudiant authentifié via Email/Mot de passe | Accès complet : poster, répondre, commenter, voter |

---

## 3. Besoins Fonctionnels

### 3.1 Gestion des comptes étudiants

| ID | Fonctionnalité | Description | Priorité |
|---|---|---|---|
| F01 | Inscription | Création d'un compte avec Nom, Prénom, Email universitaire, Mot de passe, Filière, Semestre | 🔴 Haute |
| F02 | Connexion | Authentification via Email + Mot de passe avec gestion de session | 🔴 Haute |
| F03 | Déconnexion | Invalidation de la session utilisateur | 🔴 Haute |
| F04 | Profil | Consultation et modification des informations personnelles | 🟡 Moyenne |

### 3.2 Gestion des questions

| ID | Fonctionnalité | Description | Priorité |
|---|---|---|---|
| F05 | Poster une question | Titre, description détaillée, choix de catégorie/module, tags optionnels | 🔴 Haute |
| F06 | Lister les questions | Affichage paginé, tri par date / votes / activité récente | 🔴 Haute |
| F07 | Consulter une question | Vue détaillée avec toutes les réponses et commentaires | 🔴 Haute |
| F08 | Modifier une question | L'auteur peut modifier sa propre question | 🟡 Moyenne |
| F09 | Supprimer une question | L'auteur peut supprimer sa propre question | 🟡 Moyenne |
| F10 | Voter sur une question | Like / Dislike (un seul vote par étudiant par question) | 🔴 Haute |
| F11 | Rechercher une question | Recherche par mots-clés dans le titre et la description | 🔴 Haute |
| F12 | Filtrer par catégorie | Filtrage selon les modules de la Filière CDL (S1 à S4) | 🔴 Haute |

### 3.3 Gestion des réponses

| ID | Fonctionnalité | Description | Priorité |
|---|---|---|---|
| F13 | Poster une réponse | Rédiger et publier une réponse à une question | 🔴 Haute |
| F14 | Modifier une réponse | L'auteur peut modifier sa propre réponse | 🟡 Moyenne |
| F15 | Supprimer une réponse | L'auteur peut supprimer sa propre réponse | 🟡 Moyenne |
| F16 | Voter sur une réponse | Like / Dislike sur les réponses (un vote par étudiant) | 🔴 Haute |
| F17 | Marquer comme acceptée | L'auteur de la question peut marquer la meilleure réponse | 🟡 Moyenne |

### 3.4 Gestion des commentaires

| ID | Fonctionnalité | Description | Priorité |
|---|---|---|---|
| F18 | Commenter une question | Ajouter un commentaire court à une question | 🔴 Haute |
| F19 | Commenter une réponse | Ajouter un commentaire court à une réponse | 🔴 Haute |
| F20 | Supprimer un commentaire | L'auteur peut supprimer son propre commentaire | 🟡 Moyenne |

---

## 4. Catégories (Modules de la Filière CDL)

Les questions sont classées selon les modules officiels de la Filière CDL, organisés par semestre :

| Semestre | Modules / Catégories |
|---|---|
| **S1** | Mathématiques · Algorithmique et bases de développement · Architecture Matérielle · Systèmes d'exploitation · Programmation Python · Langues étrangères 1 · Méthodologie de travail universitaire |
| **S2** | Culture Digitale · Réseaux Informatique · Bases de Données Relationnelles · Langues étrangères 2 · Technologies Web (HTML/CSS) · Développement Web (PHP/LARAVEL) · Structure de données en C |
| **S3** | Mathématiques 2 · Programmation Orientée Objet Java · Ingénierie Logicielle · Analyse et Conception Orientées Objet UML · Programmation JAVA Avancée · Langues Étrangères 3 · Compétences Culturelles et Artistiques |
| **S4** | Développement Mobile · Technologie JEE · Bases de Données Avancées · Langues Étrangères 4 · Développement Personnel · PFE · SFE |

---

## 5. Besoins Non Fonctionnels

| Catégorie | Exigence |
|---|---|
| **Sécurité** | Hashage des mots de passe (BCrypt ou SHA-256), protection contre les injections SQL, gestion des sessions |
| **Performance** | Temps de chargement des pages < 2 secondes, pagination des résultats (10–20 questions/page) |
| **Responsive Design** | Interface adaptée aux écrans desktop, tablette et mobile (Bootstrap 5) |
| **Compatibilité** | Navigateurs modernes : Chrome, Firefox, Edge, Safari |
| **Maintenabilité** | Architecture MVC claire, code commenté, séparation des couches Présentation / Métier / Données |
| **Disponibilité** | Application déployable sur serveur local (Tomcat / WildFly / Payara) |

---

## 6. Architecture Technique

### 6.1 Stack technologique

| Couche | Technologie | Rôle |
|---|---|---|
| **Présentation** | JSP + Bootstrap 5 + CSS | Vues HTML dynamiques, interface responsive |
| **Contrôleur** | Servlets Jakarta EE | Traitement des requêtes HTTP, logique de routing |
| **Métier** | EJB (Session Beans) ou Classes Services | Logique métier, règles de gestion |
| **Persistance** | JPA (Hibernate) ou JDBC | Accès et manipulation de la base de données |
| **Base de données** | MySQL 8+ | Stockage des données (étudiants, questions, réponses…) |
| **Serveur** | Apache Tomcat 10 / WildFly | Déploiement de l'application Jakarta EE |

### 6.2 Schéma de la base de données (tables principales)

| Table | Champs principaux |
|---|---|
| `etudiant` | `id`, `nom`, `prenom`, `email`, `mot_de_passe`, `filiere`, `semestre`, `date_inscription` |
| `question` | `id`, `titre`, `description`, `date_creation`, `nb_vues`, `etudiant_id`, `categorie_id` |
| `categorie` | `id`, `nom_module`, `semestre` (S1/S2/S3/S4) |
| `reponse` | `id`, `contenu`, `date_creation`, `est_acceptee`, `question_id`, `etudiant_id` |
| `commentaire` | `id`, `contenu`, `date_creation`, `question_id` (nullable), `reponse_id` (nullable), `etudiant_id` |
| `vote` | `id`, `type` (LIKE/DISLIKE), `etudiant_id`, `question_id` (nullable), `reponse_id` (nullable) |

---

## 7. Interfaces Utilisateur (Maquettes Fonctionnelles)

| Page / Vue | Description |
|---|---|
| **Page d'accueil** | Liste des questions récentes avec barre de recherche et filtres par catégorie/semestre |
| **Page Inscription** | Formulaire d'inscription avec validation des champs |
| **Page Connexion** | Formulaire Email + Mot de passe |
| **Page Question (détail)** | Question + toutes les réponses triées par votes + zone de commentaires + formulaire réponse |
| **Page Poster une question** | Formulaire : Titre, Description (éditeur de texte), Catégorie, Tags |
| **Page Profil étudiant** | Informations personnelles, historique des questions posées et réponses données |
| **Page Résultats de recherche** | Affichage filtré des questions correspondant aux mots-clés saisis |

---

## 8. Cas d'Utilisation Principaux

### Étudiant Non Connecté (Visiteur)

- Consulter la liste des questions
- Lire une question et ses réponses
- Rechercher une question
- Filtrer par catégorie
- S'inscrire / Se connecter

### Étudiant Connecté

- Tout ce que fait le visiteur, **plus** :
- Poster, modifier, supprimer ses propres questions
- Répondre à une question, modifier/supprimer sa réponse
- Commenter des questions et réponses
- Voter (Like/Dislike) sur questions et réponses
- Marquer une réponse comme acceptée *(auteur de la question uniquement)*
- Gérer son profil

---

## 9. Contraintes et Règles de Gestion

- Un étudiant ne peut voter qu'une seule fois par question/réponse *(peut changer son vote)*
- Seul l'auteur d'une question peut marquer une réponse comme acceptée
- Seul l'auteur peut modifier ou supprimer ses propres contributions
- Une question doit obligatoirement être associée à une catégorie
- Le titre d'une question doit faire entre **10 et 150 caractères**
- La description d'une question doit faire au minimum **20 caractères**
- Un commentaire ne peut pas dépasser **500 caractères**
- L'email doit être **unique** dans la base de données
- Le mot de passe doit contenir au moins **8 caractères**

---

## 10. Livrables Attendus

| Livrable | Description |
|---|---|
| **Code source** | Projet Jakarta EE complet et fonctionnel (WAR déployable) |
| **Base de données** | Script SQL de création des tables + données de test |
| **Documentation** | Rapport technique : diagrammes UML (Cas d'utilisation, Classe, Séquence) |
| **Présentation** | Soutenance avec démonstration de l'application en fonctionnement |

---

## 11. Planning Prévisionnel

| Phase | Tâches | Durée estimée |
|---|---|---|
| **Phase 1** — Analyse | Lecture du cahier des charges, diagrammes UML, modèle BDD | 1 semaine |
| **Phase 2** — Base | Mise en place du projet JEE, connexion BDD, authentification | 1 semaine |
| **Phase 3** — Fonctionnel | CRUD Questions/Réponses/Commentaires, système de votes | 2 semaines |
| **Phase 4** — Interface | Intégration Bootstrap, interface responsive, recherche/filtrage | 1 semaine |
| **Phase 5** — Tests | Tests fonctionnels, correction des bugs, optimisation | 1 semaine |
| **Phase 6** — Livraison | Documentation finale, préparation soutenance | 3 jours |

---

*Document rédigé pour le cours Jakarta EE — Filière CDL*
