package repository;

import modele.OrdonnanceFille;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface OrdonnanceFilleRepository extends JpaRepository<OrdonnanceFille, Long> {
}