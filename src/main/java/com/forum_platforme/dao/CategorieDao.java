package com.forum_platforme.dao;

import com.forum_platforme.entity.Categorie;
import com.forum_platforme.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

import java.util.List;
import java.util.Optional;

/**
 * DAO pour l'entité Categorie.
 */
public class CategorieDao {

    public List<Categorie> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Categorie> q = em.createQuery(
                "SELECT c FROM Categorie c ORDER BY c.semestre, c.nomModule", Categorie.class);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Categorie> findBySemestre(String semestre) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Categorie> q = em.createQuery(
                "SELECT c FROM Categorie c WHERE c.semestre = :semestre ORDER BY c.nomModule", Categorie.class);
            q.setParameter("semestre", semestre);
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public Optional<Categorie> findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            Categorie c = em.find(Categorie.class, id);
            return Optional.ofNullable(c);
        } finally {
            em.close();
        }
    }
}
