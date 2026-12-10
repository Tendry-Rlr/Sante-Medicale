package dto;

import java.util.Arrays;

public class ConsultationDTO {
    private double temperature;
    private double tension;
    private double poids;
    private double bpm;

    private Long patientId;
    private Long medecinId;
    private Long etablissementId;

    private String ordonnanceNom;
    private String daty; 

    public String getDaty() {
        return daty;
    }

    public void setDaty(String daty) {
        this.daty = daty;
    }

    private Long[] medicamentIds = new Long[1];
    private Long[] posologieIds = new Long[1];
    private Long[] durees = new Long[1];

    private Long nbLignesOrdonnance = 1L;

    public void afficher() {
        System.out.println("=== ConsultationDTO ===");
        System.out.println("temperature      : " + temperature);
        System.out.println("tension          : " + tension);
        System.out.println("poids            : " + poids);
        System.out.println("bpm              : " + bpm);
        System.out.println("patientId        : " + patientId);
        System.out.println("medecinId        : " + medecinId);
        System.out.println("etablissementId  : " + etablissementId);
        System.out.println("daty  : " + daty);
        System.out.println("ordonnanceNom    : " + ordonnanceNom);
        System.out.println("nombre ligne    : " + nbLignesOrdonnance);
        System.out.println("medicamentIds    : " + Arrays.toString(medicamentIds));
        System.out.println("posologieIds     : " + Arrays.toString(posologieIds));
        System.out.println("durees           : " + Arrays.toString(durees));
    }

    public double getTemperature() {
        return temperature;
    }

    public void setTemperature(double temperature) {
        this.temperature = temperature;
    }

    public double getTension() {
        return tension;
    }

    public void setTension(double tension) {
        this.tension = tension;
    }

    public double getPoids() {
        return poids;
    }

    public void setPoids(double poids) {
        this.poids = poids;
    }

    public double getBpm() {
        return bpm;
    }

    public void setBpm(double bpm) {
        this.bpm = bpm;
    }

    public Long getPatientId() {
        return patientId;
    }

    public void setPatientId(Long patientId) {
        this.patientId = patientId;
    }

    public Long getMedecinId() {
        return medecinId;
    }

    public void setMedecinId(Long medecinId) {
        this.medecinId = medecinId;
    }

    public Long getEtablissementId() {
        return etablissementId;
    }

    public void setEtablissementId(Long etablissementId) {
        this.etablissementId = etablissementId;
    }

    public String getOrdonnanceNom() {
        return ordonnanceNom;
    }

    public void setOrdonnanceNom(String ordonnanceNom) {
        this.ordonnanceNom = ordonnanceNom;
    }

    public Long getNbLignesOrdonnance() {
        return nbLignesOrdonnance;
    }

    public void setNbLignesOrdonnance(Long nbLignesOrdonnance) {
        if (nbLignesOrdonnance == null || nbLignesOrdonnance < 0) {
            throw new IllegalArgumentException("Le nombre de lignes d'ordonnance doit être positif ou nul");
        }

        int taille = Math.toIntExact(nbLignesOrdonnance);
        this.nbLignesOrdonnance = nbLignesOrdonnance;
        medicamentIds = redimensionner(medicamentIds, taille);
        posologieIds = redimensionner(posologieIds, taille);
        durees = redimensionner(durees, taille);
    }

    private Long[] redimensionner(Long[] valeurs, int taille) {
        return Arrays.copyOf(valeurs == null ? new Long[0] : valeurs, taille);
    }

    public Long[] getMedicamentIds() {
        return medicamentIds;
    }

    public void setMedicamentIds(Long[] medicamentIds) {
        this.medicamentIds = medicamentIds;
    }

    public Long[] getPosologieIds() {
        return posologieIds;
    }

    public void setPosologieIds(Long[] posologieIds) {
        this.posologieIds = posologieIds;
    }

    public Long[] getDurees() {
        return durees;
    }

    public void setDurees(Long[] durees) {
        this.durees = durees;
    }
}
