package com.forum_platforme.dao;

import com.forum_platforme.entity.Etudiant;
import com.forum_platforme.util.JpaUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.TypedQuery;

import java.util.Optional;

/**
 * DAO pour l'entité Etudiant.
 */
public class EtudiantDao {

    public Optional<Etudiant> findById(Long id) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            Etudiant e = em.find(Etudiant.class, id);
            return Optional.ofNullable(e);
        } finally {
            em.close();
        }
    }

    public Optional<Etudiant> findByEmail(String email) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            TypedQuery<Etudiant> q = em.createQuery(
                "SELECT e FROM Etudiant e WHERE e.email = :email", Etudiant.class);
            q.setParameter("email", email);
            return Optional.ofNullable(q.getSingleResult());
        } catch (NoResultException ex) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }

    public boolean existsByEmail(String email) {
        return findByEmail(email).isPresent();
    }

    public Etudiant save(Etudiant etudiant) {
        EntityManager em = JpaUtil.getEntityManager();
        try {
            em.getTransaction().begin();
            if (etudiant.getId() == null) {
                em.persist(etudiant);
            } else {
                etudiant = em.merge(etudiant);
            }
            em.getTransaction().commit();
            return etudiant;
        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw e;
        } finally {
            em.close();
        }
    }
}
