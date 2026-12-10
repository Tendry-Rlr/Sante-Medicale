package service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import modele.Medicament;
import repository.MedicamentRepository;

@Service
public class MedicamentService {
    @Autowired
    private MedicamentRepository medicamentRepository;

    public List<Medicament> getAll() {
        return medicamentRepository.findAll();
    }

    public Medicament findById(Long id) {
        return this.medicamentRepository.findById(id).orElse(null);
    }
}
