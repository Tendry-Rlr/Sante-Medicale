package controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.context.support.SpringBeanAutowiringSupport;

import annotation.controller.FrontController;
import annotation.controller.UrlMapping;
import dto.ConsultationDTO;
import service.ConsultationService;
import service.EtablissementService;
import service.MedecinService;
import service.MedicamentService;
import service.PatientService;
import service.PosologieService;
import tools.ModelAndView;

@FrontController
public class ConsultationController {
    @Autowired
    private ConsultationService consultationService;

    @Autowired
    private MedecinService medecinService;

    @Autowired
    private EtablissementService etablissementService;

    @Autowired
    private PatientService patientService;

    @Autowired
    private MedicamentService medicamentService;

    @Autowired
    private PosologieService posologieService;

    public ConsultationController() {
        SpringBeanAutowiringSupport.processInjectionBasedOnCurrentContext(this);
    }

    @UrlMapping(url = "/consultations")
    public ModelAndView liste(Long id) {
        ModelAndView model = new ModelAndView();
        if (id != null) {
            model.setView("consultation/fiche");
            model.addAttribute("consultation", consultationService.findById(id));
        } else {
            model.setView("consultation/list");
            model.addAttribute("consultations", consultationService.getAll());
        }

        return model;
    }

    @UrlMapping(url = "/consultations/form")
    public ModelAndView form() {
        ModelAndView model = new ModelAndView();
        model.setView("consultation/form");

        model.addAttribute("medecins", medecinService.getAll());
        model.addAttribute("etablissements", etablissementService.getAll());
        model.addAttribute("patients", patientService.findAll());
        model.addAttribute("medicaments", medicamentService.getAll());
        model.addAttribute("posologies", posologieService.getAll());

        return model;
    }

    @UrlMapping(url = "/consultations/save", methode = "POST")
    public String save(
            ConsultationDTO consultationDTO,
            Long[] medicamentIds,
            Long[] posologieIds,
            Long[] durees) {

        consultationDTO.setMedicamentIds(medicamentIds);
        consultationDTO.setPosologieIds(posologieIds);
        consultationDTO.setDurees(durees);
        consultationDTO.afficher();

        consultationService.saveTransaction(consultationDTO);

        return "redirect:/consultations";
    }
}