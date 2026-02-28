-- =============================================================================
-- Plateforme Questions-Réponses CDL — Schéma MySQL 8+
-- Phase 1 — Cahier des charges CDL Forum
-- =============================================================================

-- Création de la base (à exécuter une seule fois)
CREATE DATABASE IF NOT EXISTS forum_cdl
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE forum_cdl;

-- -----------------------------------------------------------------------------
-- Table : etudiant
-- -----------------------------------------------------------------------------
CREATE TABLE etudiant (
  id                BIGINT AUTO_INCREMENT PRIMARY KEY,
  nom               VARCHAR(100) NOT NULL,
  prenom            VARCHAR(100) NOT NULL,
  email             VARCHAR(255) NOT NULL,
  mot_de_passe      VARCHAR(255) NOT NULL COMMENT 'Hash BCrypt ou SHA-256',
  filiere           VARCHAR(100) NOT NULL,
  semestre          VARCHAR(10)  NOT NULL,
  date_inscription   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT uq_etudiant_email UNIQUE (email)
  -- Règle "mot de passe min. 8 caractères" : à valider à l'inscription (avant hash)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table : categorie (modules CDL S1–S4)
-- -----------------------------------------------------------------------------
CREATE TABLE categorie (
  id         BIGINT AUTO_INCREMENT PRIMARY KEY,
  nom_module VARCHAR(255) NOT NULL,
  semestre   VARCHAR(10)  NOT NULL COMMENT 'S1, S2, S3 ou S4'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table : question
-- -----------------------------------------------------------------------------
CREATE TABLE question (
  id           BIGINT AUTO_INCREMENT PRIMARY KEY,
  titre        VARCHAR(150) NOT NULL,
  description  TEXT         NOT NULL,
  date_creation DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  nb_vues      INT          NOT NULL DEFAULT 0,
  etudiant_id  BIGINT       NOT NULL,
  categorie_id BIGINT       NOT NULL,
  CONSTRAINT chk_question_titre       CHECK (CHAR_LENGTH(titre) BETWEEN 10 AND 150),
  CONSTRAINT chk_question_description CHECK (CHAR_LENGTH(description) >= 20),
  CONSTRAINT fk_question_etudiant    FOREIGN KEY (etudiant_id)  REFERENCES etudiant(id)  ON DELETE CASCADE,
  CONSTRAINT fk_question_categorie   FOREIGN KEY (categorie_id) REFERENCES categorie(id) ON DELETE RESTRICT,
  INDEX idx_question_categorie (categorie_id),
  INDEX idx_question_date (date_creation),
  INDEX idx_question_etudiant (etudiant_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table : reponse
-- -----------------------------------------------------------------------------
CREATE TABLE reponse (
  id            BIGINT   AUTO_INCREMENT PRIMARY KEY,
  contenu       TEXT     NOT NULL,
  date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  est_acceptee  TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1 = acceptée par l''auteur de la question',
  question_id   BIGINT   NOT NULL,
  etudiant_id   BIGINT   NOT NULL,
  CONSTRAINT fk_reponse_question  FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE,
  CONSTRAINT fk_reponse_etudiant   FOREIGN KEY (etudiant_id)  REFERENCES etudiant(id)  ON DELETE CASCADE,
  INDEX idx_reponse_question (question_id),
  INDEX idx_reponse_etudiant (etudiant_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table : commentaire (sur question ou sur réponse)
-- -----------------------------------------------------------------------------
CREATE TABLE commentaire (
  id            BIGINT   AUTO_INCREMENT PRIMARY KEY,
  contenu       VARCHAR(500) NOT NULL,
  date_creation DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  question_id   BIGINT       NULL COMMENT 'Null si commentaire sur une réponse',
  reponse_id    BIGINT       NULL COMMENT 'Null si commentaire sur une question',
  etudiant_id   BIGINT       NOT NULL,
  CONSTRAINT chk_commentaire_contenu CHECK (CHAR_LENGTH(contenu) <= 500),
  CONSTRAINT chk_commentaire_cible   CHECK (
    (question_id IS NOT NULL AND reponse_id IS NULL) OR
    (question_id IS NULL AND reponse_id IS NOT NULL)
  ),
  CONSTRAINT fk_commentaire_question FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE,
  CONSTRAINT fk_commentaire_reponse  FOREIGN KEY (reponse_id)  REFERENCES reponse(id)  ON DELETE CASCADE,
  CONSTRAINT fk_commentaire_etudiant FOREIGN KEY (etudiant_id)  REFERENCES etudiant(id) ON DELETE CASCADE,
  INDEX idx_commentaire_question (question_id),
  INDEX idx_commentaire_reponse (reponse_id),
  INDEX idx_commentaire_etudiant (etudiant_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- -----------------------------------------------------------------------------
-- Table : vote (LIKE/DISLIKE sur question ou sur réponse — un par étudiant)
-- -----------------------------------------------------------------------------
CREATE TABLE vote (
  id          BIGINT   AUTO_INCREMENT PRIMARY KEY,
  type        VARCHAR(10) NOT NULL COMMENT 'LIKE ou DISLIKE',
  etudiant_id BIGINT   NOT NULL,
  question_id BIGINT   NULL COMMENT 'Null si vote sur une réponse',
  reponse_id  BIGINT   NULL COMMENT 'Null si vote sur une question',
  CONSTRAINT chk_vote_type CHECK (type IN ('LIKE', 'DISLIKE')),
  CONSTRAINT chk_vote_cible CHECK (
    (question_id IS NOT NULL AND reponse_id IS NULL) OR
    (question_id IS NULL AND reponse_id IS NOT NULL)
  ),
  CONSTRAINT uq_vote_question UNIQUE (etudiant_id, question_id),
  CONSTRAINT uq_vote_reponse  UNIQUE (etudiant_id, reponse_id),
  CONSTRAINT fk_vote_etudiant  FOREIGN KEY (etudiant_id) REFERENCES etudiant(id) ON DELETE CASCADE,
  CONSTRAINT fk_vote_question FOREIGN KEY (question_id) REFERENCES question(id) ON DELETE CASCADE,
  CONSTRAINT fk_vote_reponse   FOREIGN KEY (reponse_id)   REFERENCES reponse(id)  ON DELETE CASCADE,
  INDEX idx_vote_question (question_id),
  INDEX idx_vote_reponse (reponse_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Note : les contraintes uq_vote_question et uq_vote_reponse garantissent un seul vote
-- par (etudiant, question) et par (etudiant, reponse). Les lignes avec question_id NULL
-- utilisent uq_vote_reponse ; celles avec reponse_id NULL utilisent uq_vote_question.

-- -----------------------------------------------------------------------------
-- Données initiales : catégories (modules Filière CDL — CDC § 4)
-- -----------------------------------------------------------------------------
INSERT INTO categorie (nom_module, semestre) VALUES
-- S1
('Mathématiques', 'S1'),
('Algorithmique et bases de développement', 'S1'),
('Architecture Matérielle', 'S1'),
('Systèmes d''exploitation', 'S1'),
('Programmation Python', 'S1'),
('Langues étrangères 1', 'S1'),
('Méthodologie de travail universitaire', 'S1'),
-- S2
('Culture Digitale', 'S2'),
('Réseaux Informatique', 'S2'),
('Bases de Données Relationnelles', 'S2'),
('Langues étrangères 2', 'S2'),
('Technologies Web (HTML/CSS)', 'S2'),
('Développement Web (PHP/LARAVEL)', 'S2'),
('Structure de données en C', 'S2'),
-- S3
('Mathématiques 2', 'S3'),
('Programmation Orientée Objet Java', 'S3'),
('Ingénierie Logicielle', 'S3'),
('Analyse et Conception Orientées Objet UML', 'S3'),
('Programmation JAVA Avancée', 'S3'),
('Langues Étrangères 3', 'S3'),
('Compétences Culturelles et Artistiques', 'S3'),
-- S4
('Développement Mobile', 'S4'),
('Technologie JEE', 'S4'),
('Bases de Données Avancées', 'S4'),
('Langues Étrangères 4', 'S4'),
('Développement Personnel', 'S4'),
('PFE', 'S4'),
('SFE', 'S4');

-- =============================================================================
-- Fin du script
-- =============================================================================
