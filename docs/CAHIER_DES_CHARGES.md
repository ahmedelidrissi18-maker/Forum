# Cahier des charges – Plateforme Forum

## 1. Contexte et objectifs

### 1.1 Contexte
Développement d’une **plateforme de forum** web permettant à des utilisateurs d’échanger via des catégories, sujets (topics) et messages (posts).

### 1.2 Objectifs
- Permettre l’inscription, la connexion et la gestion du profil utilisateur.
- Organiser les échanges en **catégories** > **sujets** > **messages**.
- Offrir des rôles (utilisateur, modérateur, administrateur) et des droits associés.
- Fournir une API REST pour l’application et, si besoin, un front-end web.

---

## 2. Périmètre fonctionnel

### 2.1 Utilisateurs
- **Inscription** : pseudo, email, mot de passe (avec confirmation).
- **Connexion / déconnexion** : authentification par session ou JWT.
- **Profil** : consultation et modification du pseudo, email, mot de passe, avatar (optionnel).
- **Rôles** : Utilisateur, Modérateur, Administrateur.

### 2.2 Catégories
- Liste des catégories (nom, description, ordre d’affichage).
- Création / modification / suppression réservées aux **administrateurs**.
- Affichage du nombre de sujets et du dernier message par catégorie.

### 2.3 Sujets (topics)
- Création d’un sujet dans une catégorie (titre + premier message).
- Liste des sujets d’une catégorie (tri par date du dernier message).
- Marquer un sujet comme **épinglé** et/ou **verrouillé** (modérateur/admin).
- Suppression / déplacement de sujet (modérateur/admin).

### 2.4 Messages (posts)
- Ajout de messages dans un sujet (contenu texte, éventuellement formatage type Markdown).
- Édition et suppression de son propre message (ou par modérateur/admin).
- Pagination des messages dans un sujet.
- Affichage auteur, date, éventuellement “édité le”.

### 2.5 Modération et administration
- **Modérateur** : éditer/supprimer messages et sujets, épingler/verrouiller sujets, avertir/utilisateurs.
- **Administrateur** : tout ce qui précède + gestion des catégories, des rôles et des utilisateurs (bannir, supprimer compte).

### 2.6 Contraintes techniques (côté projet actuel)
- Backend : **Java**, stack **Jakarta EE** (JAX-RS, CDI, Servlet), build **Maven**, déploiement **WAR**.
- API **REST** (JSON).
- Persistance en base de données (à préciser : PostgreSQL, MySQL, etc.).
- Authentification : session ou JWT selon choix d’architecture.

---

## 3. Acteurs et cas d’usage (résumé)

| Acteur            | Actions principales |
|-------------------|---------------------|
| Visiteur         | Voir catégories, sujets, messages ; s’inscrire / se connecter |
| Utilisateur      | Créer/éditer/supprimer ses sujets et messages ; modifier son profil |
| Modérateur       | Modérer sujets et messages ; épingler/verrouiller ; avertir |
| Administrateur   | Gestion catégories, rôles, utilisateurs ; configuration globale |

---

## 4. Règles métier importantes

- Un **sujet** appartient à une **catégorie** et est créé par un **utilisateur**.
- Un **message** appartient à un **sujet** et est rédigé par un **utilisateur**.
- Seul l’auteur ou un modérateur/admin peut éditer/supprimer un message ou un sujet.
- Un sujet verrouillé n’accepte plus de nouveaux messages (sauf déverrouillage).
- Les contenus (messages, titres) peuvent être soumis à des règles de modération (taille max, caractères interdits, etc.).

---

## 5. Contraintes non fonctionnelles

- **Sécurité** : mots de passe hashés (ex. BCrypt), protection CSRF, validation des entrées, contrôle d’accès par rôle.
- **Performance** : pagination systématique pour listes (sujets, messages), indexation base de données.
- **Disponibilité** : objectif 99 % (à affiner selon hébergement).
- **Compatibilité** : navigateurs récents pour le front-end ; API consommable par client web ou mobile.

---

## 6. Livrables attendus

1. **Backend** : API REST documentée (OpenAPI/Swagger souhaitable), déployable en WAR.
2. **Base de données** : schéma (scripts SQL ou migrations), peuplage initial si besoin.
3. **Tests** : tests unitaires et d’intégration sur les parties critiques (auth, CRUD, droits).
4. **Documentation** : cahier des charges (ce document), plan de développement, README technique (installation, lancement, variables d’environnement).

---

*Document de référence pour le projet Forum_platforme. À adapter selon contraintes réelles (hébergeur, base de données, choix d’authentification).*
