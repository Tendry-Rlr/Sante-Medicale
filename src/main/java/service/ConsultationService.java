package service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import dto.ConsultationDTO;
import modele.Consultation;
import modele.Ordonnance;
import repository.ConsultationRepository;

@Service
public class ConsultationService {
    private final ConsultationRepository consultationRepository;
    private final MedecinService medecinService;
    private final EtablissementService etablissementService;
    private final PatientService patientService;
    private final OrdonnanceService ordonnanceService;

    public ConsultationService(ConsultationRepository consultationRepository, EtablissementService etablissementService,
            MedecinService medecinService, PatientService patientService, OrdonnanceService ordonnanceService) {
        this.consultationRepository = consultationRepository;
        this.medecinService = medecinService;
        this.etablissementService = etablissementService;
        this.patientService = patientService;
        this.ordonnanceService = ordonnanceService;
    }

    public List<Consultation> getAll() {
        return consultationRepository.findAll();
    }

    @Transactional
    public void saveTransaction(ConsultationDTO consultationDTO) {
        Consultation consultation = new Consultation();

        // ordonnance
        Ordonnance ordonnance = new Ordonnance();
        ordonnance.setNom(consultationDTO.getOrdonnanceNom());

        Ordonnance nouveauOrdonnance = ordonnanceService.saveWithDetails(consultationDTO);

        // identification
        consultation.setEtablissement(etablissementService.findById(consultationDTO.getEtablissementId()));
        consultation.setPatient(patientService.find(consultationDTO.getPatientId()));
        consultation.setMedecin(medecinService.findById(consultationDTO.getMedecinId()));
        consultation.setDaty(java.sql.Date.valueOf(consultationDTO.getDaty()));

        consultation.setOrdonnance(nouveauOrdonnance);

        // parametres
        consultation.setPoids(consultationDTO.getPoids());
        consultation.setTemperature(consultationDTO.getTemperature());
        consultation.setTension(consultationDTO.getTension());
        consultation.setBpm(consultationDTO.getBpm());

        save(consultation);
    }

    public void save(Consultation consultation) {
        System.out.println("INsertion du consultation");
        consultationRepository.save(consultation);
    }

    public List<Consultation> findByPatient(Long idPatient) {
        return this.consultationRepository.findByPatientId(idPatient);
    }

    @Transactional(readOnly = true)
    public Consultation findById(Long id) {
        return this.consultationRepository.findByIdWithOrdonnanceLignes(id).orElse(null);
    }
}
