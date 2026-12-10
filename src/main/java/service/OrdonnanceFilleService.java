package service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import modele.OrdonnanceFille;
import repository.OrdonnanceFilleRepository;

@Service
public class OrdonnanceFilleService {
    @Autowired
    private OrdonnanceFilleRepository ordonnanceFilleRepository;

    public void save(OrdonnanceFille o) {
        System.out.println("Insertion de l'ordonnance fille");
        ordonnanceFilleRepository.save(o);
    }
}
