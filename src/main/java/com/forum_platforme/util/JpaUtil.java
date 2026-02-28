package com.forum_platforme.util;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

/**
 * Fournit l'EntityManager pour l'accès JPA (contexte Tomcat, RESOURCE_LOCAL).
 */
public final class JpaUtil {

    private static final String PERSISTENCE_UNIT = "ForumPlatformPU";
    private static volatile EntityManagerFactory emf;

    private JpaUtil() {
    }

    public static EntityManager getEntityManager() {
        return getEntityManagerFactory().createEntityManager();
    }

    public static EntityManagerFactory getEntityManagerFactory() {
        if (emf == null) {
            synchronized (JpaUtil.class) {
                if (emf == null) {
                    emf = Persistence.createEntityManagerFactory(PERSISTENCE_UNIT);
                }
            }
        }
        return emf;
    }

    public static void closeEntityManagerFactory() {
        if (emf != null && emf.isOpen()) {
            emf.close();
            emf = null;
        }
    }
}
