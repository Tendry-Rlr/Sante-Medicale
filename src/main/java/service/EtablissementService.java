package service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import modele.Etablissement;
import repository.EtablissementRepository;

@Service
public class EtablissementService {
    @Autowired
    private EtablissementRepository etablissementRepository;

    public List<Etablissement> getAll() {
        return etablissementRepository.findAll();
    }
}
