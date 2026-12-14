package repository;

import modele.Consultation;

import java.util.List;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface ConsultationRepository extends JpaRepository<Consultation, Long> {
    List<Consultation> findByPatientId(Long idPatient);

    @Query("""
            SELECT DISTINCT c FROM Consultation c
            JOIN FETCH c.patient
            JOIN FETCH c.medecin
            JOIN FETCH c.etablissement
            JOIN FETCH c.ordonnance o
            LEFT JOIN FETCH o.lignes
            WHERE c.id = :id
            """)
    Optional<Consultation> findByIdWithOrdonnanceLignes(@Param("id") Long id);
}