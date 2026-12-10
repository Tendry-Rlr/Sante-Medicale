package service;

import java.util.List;

import org.springframework.stereotype.Service;

import modele.Consultation;
import repository.ConsultationRepository;

@Service
public class ConsultationService {
    private final ConsultationRepository consultationRepository;

    public ConsultationService(ConsultationRepository consultationRepository) {
        this.consultationRepository = consultationRepository;
    }

    public List<Consultation> getAll() {
        return consultationRepository.findAll();
    }

       
}
