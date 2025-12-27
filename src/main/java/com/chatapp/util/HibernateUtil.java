
package com.chatapp.util;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

import java.util.HashMap;
import java.util.Map;

/**
 * Utility class for Hibernate operations
 */
public class HibernateUtil {
    private static final String PERSISTENCE_UNIT_NAME = "ChatAppPU";
    private static volatile EntityManagerFactory entityManagerFactory;

    private static String firstNonBlank(String... values) {
        if (values == null) {
            return null;
        }
        for (String value : values) {
            if (value != null && !value.trim().isEmpty()) {
                return value;
            }
        }
        return null;
    }

    private static Map<String, Object> buildJpaOverridesFromEnv() {
        // Allow configuration without committing credentials.
        // Env vars (preferred): CHATAPP_DB_URL, CHATAPP_DB_USER, CHATAPP_DB_PASSWORD
        // Java system properties fallback: chatapp.db.url, chatapp.db.user, chatapp.db.password
        String url = firstNonBlank(
                System.getenv("CHATAPP_DB_URL"),
                System.getProperty("chatapp.db.url")
        );
        String user = firstNonBlank(
                System.getenv("CHATAPP_DB_USER"),
                System.getProperty("chatapp.db.user")
        );
        String password = firstNonBlank(
                System.getenv("CHATAPP_DB_PASSWORD"),
                System.getProperty("chatapp.db.password")
        );

        Map<String, Object> overrides = new HashMap<>();
        if (url != null) {
            overrides.put("jakarta.persistence.jdbc.url", url);
        }
        if (user != null) {
            overrides.put("jakarta.persistence.jdbc.user", user);
        }
        if (password != null) {
            overrides.put("jakarta.persistence.jdbc.password", password);
        }
        return overrides;
    }

    public static EntityManager getEntityManager() {
        if (entityManagerFactory == null) {
            synchronized (HibernateUtil.class) {
                if (entityManagerFactory == null) {
                    try {
                        Map<String, Object> overrides = buildJpaOverridesFromEnv();
                        entityManagerFactory = overrides.isEmpty()
                                ? Persistence.createEntityManagerFactory(PERSISTENCE_UNIT_NAME)
                                : Persistence.createEntityManagerFactory(PERSISTENCE_UNIT_NAME, overrides);
                    } catch (Exception e) {
                        System.err.println("Failed to create EntityManagerFactory: " + e.getMessage());
                        throw new RuntimeException("Could not initialize JPA", e);
                    }
                }
            }
        }
        return entityManagerFactory.createEntityManager();
    }

    public static void shutdown() {
        if (entityManagerFactory != null && entityManagerFactory.isOpen()) {
            entityManagerFactory.close();
        }
    }
}
