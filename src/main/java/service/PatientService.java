package service;

import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import modele.Patient;
import repository.PatientRepository;

@Service
public class PatientService {
    @Autowired
    private PatientRepository patientRepository;

    public List<Patient> findAll() {
        return patientRepository.findAll();
    }

    public void save(Patient p) {
        this.patientRepository.save(p);
    }

    public void remove(Long id) {
        if (id != null && patientRepository.existsById(id)) {
            patientRepository.deleteById(id);
        }
    }

    public Patient find(Long id) {
        return this.patientRepository.findById(id).orElse(null);
    }

    public String sourceQRCode(Long id) {
        // a mettre dans app.properties
        String path = "http://localhost:77/patients/" + id + "/qrcode/" + id + "_qrcode.jpeg";
        
        return path;
    }

}
