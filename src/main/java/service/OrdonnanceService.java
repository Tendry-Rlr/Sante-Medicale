package service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import dto.ConsultationDTO;
import modele.Ordonnance;
import modele.OrdonnanceFille;
import repository.OrdonnanceRepository;

@Service
public class OrdonnanceService {
    @Autowired
    private OrdonnanceRepository ordonnanceRepository;

    @Autowired
    private MedicamentService medicamentService;

    @Autowired
    private PosologieService posologieService;

    @Autowired
    private OrdonnanceFilleService ordonnanceFilleService;

    public Ordonnance findById(Long id) {
        return this.ordonnanceRepository.findById(id).orElse(null);
    }

    public Ordonnance save(Ordonnance o) {
        System.out.println("insertion de l'ordonnance mere");
        return this.ordonnanceRepository.save(o);
    }

    public Ordonnance saveWithDetails(ConsultationDTO consultationDTO) {
        Ordonnance nouveau = save(new Ordonnance(consultationDTO.getOrdonnanceNom()));

        OrdonnanceFille fille = null;
        for (int i = 0; i < consultationDTO.getNbLignesOrdonnance(); i++) {
            fille = new OrdonnanceFille();
            fille.setOrdonnance(nouveau);
            fille.setPosologie(posologieService.findById(consultationDTO.getPosologieIds()[i]));
            fille.setMedicament(medicamentService.findById(consultationDTO.getMedicamentIds()[i]));
            fille.setDureeJours(consultationDTO.getDurees()[i].doubleValue());

            ordonnanceFilleService.save(fille);
        }
        
        return nouveau;
    }
}
