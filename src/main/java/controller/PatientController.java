package controller;

import java.io.IOException;
import java.util.List;
import java.util.Properties;
import java.util.concurrent.TimeoutException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.context.support.SpringBeanAutowiringSupport;

import annotation.controller.FrontController;
import annotation.controller.UrlMapping;
import annotation.controller.WebAPI;
import dto.PatientDTO;
import modele.Patient;
import service.PatientService;
import service.PropertiesService;
import tools.ModelAndView;

@FrontController
public class PatientController {
    @Autowired
    private PatientService patientService;

    public PatientController() {
        SpringBeanAutowiringSupport.processInjectionBasedOnCurrentContext(this);
    }

    @UrlMapping(url = "/")
    public ModelAndView accueil() {
        ModelAndView model = new ModelAndView();
        model.setView("index");

        return model;
    }

    @UrlMapping(url = "/patients")
    public ModelAndView liste(Long id) {
        ModelAndView modele = new ModelAndView();
        if (id != null) {
            modele.setView("patient-fiche");
            modele.addAttribute("patient", this.patientService.find(id));
            modele.addAttribute("qrcodeSrc", this.patientService.sourceQRCode(id));
        } else {
            modele.setView("patients");
            List<Patient> liste = patientService.findAll();
            modele.addAttribute("patients", liste);
        }
        return modele;
    }

    @UrlMapping(url = "/patients/form")
    public ModelAndView form() {
        ModelAndView modelAndView = new ModelAndView();
        modelAndView.setView("patient-form");
        return modelAndView;
    }

    @UrlMapping(url = "/patients/save", methode = "POST")
    public String save(PatientDTO patientDTO) {
        System.out.println("nom :" + patientDTO.getNom() + ", prenom : " + patientDTO.getPrenom() + ", date : "
                + patientDTO.getDateNaissance() + ", genre : " + patientDTO.getGenre());

        Patient p;
        if (patientDTO.getId() != null) {
            p = this.patientService.find(patientDTO.getId());
        } else {
            p = new Patient();
        }

        p.setNom(patientDTO.getNom());
        p.setPrenom(patientDTO.getPrenom());
        p.setDateNaissance(java.sql.Date.valueOf(patientDTO.getDateNaissance()));
        p.setGenre(patientDTO.getGenre());

        Patient nouveau = this.patientService.save(p);

        // envoyer le message
        try {
            p.afficher();
            String adresse = PropertiesService.getProperty("adresse"),
                queueName = PropertiesService.getProperty("patientQueue");
            System.out.println("adresse : " + adresse + ", queue : " + queueName);

            patientService.sendMessage(adresse, queueName, nouveau.getId().toString());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "redirect:/patients";
    }

    @UrlMapping(url = "/patients/remove")
    public String remove(Long id) {
        this.patientService.remove(id);
        return "redirect:/patients";
    }

    @UrlMapping(url = "/patients/updateForm")
    public ModelAndView updateForm(Long id) {
        ModelAndView model = new ModelAndView();
        model.setView("patient-update");
        model.addAttribute("patient", this.patientService.find(id));
        return model;
    }

    @WebAPI
    @UrlMapping(url = "/api/patients")
    public List<Patient> getAll() {
        return this.patientService.findAll();
    }

    @WebAPI
    @UrlMapping(url = "/api/patient")
    public Patient apiPatientById(Long id) {
        return this.patientService.find(id);
    }
}
