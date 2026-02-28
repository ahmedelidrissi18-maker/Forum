# Forum Plateforme — CDL (Questions-Réponses)

Application web Jakarta EE : plateforme de questions-réponses pour la Filière CDL (cahier des charges : `Cahier_des_Charges_CDL_Forum.md`).

## Stack

- **Serveur** : Apache Tomcat 10 (ou 11)
- **Base de données** : MySQL 8+
- **Technologies** : Servlets, JSP, JPA (Hibernate), Bootstrap 5

## Configuration Tomcat et MySQL

Voir **[docs/CONFIG_TOMCAT_MYSQL.md](docs/CONFIG_TOMCAT_MYSQL.md)** pour :

- Création de la base `forum_cdl`
- Connexion (persistence.xml ou DataSource JNDI)
- Déploiement du WAR sur Tomcat

## Build et déploiement

```bash
mvn clean package
```

Déployer le fichier `target/Forum_platforme-1.0-SNAPSHOT.war` dans le répertoire `webapps` de Tomcat.

## Documentation

- [Cahier des charges](Cahier_des_Charges_CDL_Forum.md)
- [Plan de développement](docs/PLAN_DEVELOPPEMENT.md)
