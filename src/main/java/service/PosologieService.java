package service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import modele.Posologie;
import repository.PosologieRepository;

@Service
public class PosologieService {
    @Autowired
    private PosologieRepository peolPosologieRepository;

    public List<Posologie> getAll() {
        return peolPosologieRepository.findAll();
    }

    public Posologie findById(Long id) {
        return this.peolPosologieRepository.findById(id).orElse(null);
    }
}
