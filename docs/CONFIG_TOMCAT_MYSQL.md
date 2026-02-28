# Configuration Tomcat et MySQL

Ce projet est configuré pour **Apache Tomcat 10** (ou 11) et **MySQL 8+**.

---

## 1. MySQL

### Créer la base

```sql
CREATE DATABASE forum_cdl
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
```

### Utilisateur (optionnel)

Pour ne pas utiliser `root` en production :

```sql
CREATE USER 'forum_user'@'localhost' IDENTIFIED BY 'votre_mot_de_passe';
GRANT ALL PRIVILEGES ON forum_cdl.* TO 'forum_user'@'localhost';
FLUSH PRIVILEGES;
```

Adaptez ensuite `username` et `password` dans la configuration (voir ci‑dessous).

---

## 2. Configuration de l’application

### Option A : Connexion directe (persistence.xml)

Fichier : `src/main/resources/META-INF/persistence.xml`

Modifier les propriétés :

- `jakarta.persistence.jdbc.url` : `jdbc:mysql://localhost:3306/forum_cdl?…`
- `jakarta.persistence.jdbc.user` : votre utilisateur MySQL
- `jakarta.persistence.jdbc.password` : votre mot de passe

### Option B : DataSource JNDI (Tomcat)

1. **context.xml** (déjà présent dans `src/main/webapp/META-INF/context.xml`)  
   Ajuster `url`, `username`, `password` selon votre MySQL.

2. **persistence.xml**  
   Remplacer les 4 propriétés `jakarta.persistence.jdbc.*` par :

   ```xml
   <non-jta-data-source>java:comp/env/jdbc/ForumDB</non-jta-data-source>
   ```

3. **Référence dans le WAR**  
   Dans `src/main/webapp/WEB-INF/web.xml`, ajouter :

   ```xml
   <resource-ref>
       <res-ref-name>jdbc/ForumDB</res-ref-name>
       <res-type>javax.sql.DataSource</res-type>
       <res-auth>Container</res-auth>
   </resource-ref>
   ```

---

## 3. Tomcat

- **Version** : Apache Tomcat 10.1+ (Jakarta EE 10) ou Tomcat 11.
- **Téléchargement** : [Apache Tomcat](https://tomcat.apache.org/).

### Déploiement du WAR

1. Build :  
   `mvn clean package`

2. Copier `target/Forum_platforme-1.0-SNAPSHOT.war` dans `tomcat/webapps/`.

3. Démarrer Tomcat ; l’application est disponible à :  
   `http://localhost:8080/Forum_platforme-1.0-SNAPSHOT/`  
   (ou le chemin correspondant si le WAR est renommé).

### Port et contexte

- Par défaut, Tomcat écoute sur le port **8080**.
- Pour changer le nom du contexte (chemin de l’application), renommer le fichier WAR (ex. `forum.war` → `http://localhost:8080/forum/`).

---

## 4. Résumé

| Élément        | Valeur / Fichier |
|----------------|-------------------|
| Serveur        | Apache Tomcat 10 (ou 11) |
| Base de données| MySQL 8+ |
| Base par défaut| `forum_cdl` |
| Connexion      | `persistence.xml` (JDBC) ou JNDI `jdbc/ForumDB` dans `context.xml` |
