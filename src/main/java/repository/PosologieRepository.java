package repository;

import modele.Posologie;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface PosologieRepository extends JpaRepository<Posologie, Long> {
}