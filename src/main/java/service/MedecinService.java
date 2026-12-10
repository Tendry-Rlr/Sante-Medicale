package service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import modele.Medecin;
import repository.MedecinRepository;

@Service
public class MedecinService {
    @Autowired
    private MedecinRepository medecinRepository;

    public List<Medecin> getAll(){
        return medecinRepository.findAll();
    }

    public Medecin findById(Long id) {
        return this.medecinRepository.findById(id).orElse(null);
    }
}
