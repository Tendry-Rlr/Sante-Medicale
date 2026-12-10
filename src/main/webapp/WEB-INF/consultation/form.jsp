<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="modele.*, java.util.List" %>

<%
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
    List<Medecin> medecins = (List<Medecin>) request.getAttribute("medecins");
    List<Etablissement> etablissements = (List<Etablissement>) request.getAttribute("etablissements");
    List<Medicament> medicaments = (List<Medicament>) request.getAttribute("medicaments");
    List<Posologie> posologies = (List<Posologie>) request.getAttribute("posologies");
%>

<!DOCTYPE html>
<html lang="fr">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Ajouter une consultation</title>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>

    <body>
        <main class="page">
            <header class="page-header">
                <h1>Ajouter une consultation</h1>
            </header>

            <section class="card">
                <form action="${pageContext.request.contextPath}/consultations/save" method="post">
                    <input id="nbLignesOrdonnance" name="nbLignesOrdonnance" type="hidden" value="1">
                    <fieldset class="form-grid">

                        <section id="parametre">
                            <h2>Paramètre</h2>

                            <div class="field">
                                <label for="temperature">Température</label>
                                <input id="temperature" type="number" name="temperature" value="0.00">
                            </div>

                            <div class="field">
                                <label for="tension">Tension artérielle</label>
                                <input id="tension" type="number" name="tension" value="0.00">
                            </div>

                            <div class="field">
                                <label for="poids">Poids</label>
                                <input id="poids" type="number" name="poids" value="0.00">
                            </div>

                            <div class="field">
                                <label for="bpm">BPM</label>
                                <input id="bpm" type="number" name="bpm" value="0.00">
                            </div>
                        </section>

                        <section id="identite">
                            <h2>Identifiant</h2>

                            <div class="field">
                                <label for="patient">Patient</label>
                                <select id="patient" name="patientId">
                                    <% for (int i = 0; i < patients.size(); i++) { %>
                                    <option value="<%= patients.get(i).getId() %>">
                                        <%= patients.get(i).getNom() %>
                                    </option>
                                    <% } %>
                                </select>
                            </div>

                            <div class="field">
                                <label for="medecin">Médecin</label>
                                <select id="medecin" name="medecinId">
                                    <% for (int i = 0; i < medecins.size(); i++) { %>
                                    <option value="<%= medecins.get(i).getId() %>">
                                        <%= medecins.get(i).getNom() %>
                                    </option>
                                    <% } %>
                                </select>
                            </div>

                            <div class="field">
                                <label for="etablissement">Établissement</label>
                                <select id="etablissement" name="etablissementId">
                                    <% for (int i = 0; i < etablissements.size(); i++) { %>
                                    <option value="<%= etablissements.get(i).getId() %>">
                                        <%= etablissements.get(i).getLibelle() %>
                                    </option>
                                    <% } %>
                                </select>
                            </div>

                            <div class="field">
                                <label for="daty">Daty</label>
                                <input id="daty" type="date" name="daty">
                            </div>
                        </section>

                        <section id="ordonnance">
                            <h2>Ordonnance</h2>

                            <div class="field">
                                <label for="ordonnanceNom">Nom de l'ordonnance</label>
                                <input id="ordonnanceNom" name="ordonnanceNom" type="text" required>
                            </div>

                            <div id="ordonnanceLignes">
                                <div class="ordonnance-ligne">
                                    <div class="field">
                                        <label>Médicament
                                            <select name="medicamentIds" required>
                                                <option value="" selected disabled>Choisir un médicament</option>
                                                <% for (Medicament medicament : medicaments) { %>
                                                <option value="<%= medicament.getId() %>">
                                                    <%= medicament.getLibelle() %>
                                                </option>
                                                <% } %>
                                            </select>
                                        </label>
                                    </div>

                                    <div class="field">
                                        <label>Posologie
                                            <select name="posologieIds" required>
                                                <option value="" selected disabled>Choisir une posologie</option>
                                                <% for (Posologie posologie : posologies) { %>
                                                <option value="<%= posologie.getId() %>">
                                                    <%= posologie.getLibelle() %>
                                                </option>
                                                <% } %>
                                            </select>
                                        </label>
                                    </div>

                                    <div class="field">
                                        <label>Durée (jours)
                                            <input name="durees" type="number" min="1" step="1" required>
                                        </label>
                                    </div>

                                    <button class="supprimer-ligne" type="button">Supprimer</button>
                                </div>
                            </div>

                            <button id="ajouterLigne" type="button">Ajouter un médicament</button>
                        </section>

                    </fieldset>

                    <div class="actions">
                        <button type="submit">Enregistrer</button>
                        <a class="button button-secondary" href="${pageContext.request.contextPath}/patients">Annuler</a>
                    </div>
                </form>
            </section>
        </main>

        <template id="modeleOrdonnanceLigne">
            <div class="ordonnance-ligne">
                <div class="field">
                    <label>Médicament
                        <select name="medicamentIds" required>
                            <option value="" selected disabled>Choisir un médicament</option>
                            <% for (Medicament medicament : medicaments) { %>
                            <option value="<%= medicament.getId() %>">
                                <%= medicament.getLibelle() %>
                            </option>
                            <% } %>
                        </select>
                    </label>
                </div>

                <div class="field">
                    <label>Posologie
                        <select name="posologieIds" required>
                            <option value="" selected disabled>Choisir une posologie</option>
                            <% for (Posologie posologie : posologies) { %>
                            <option value="<%= posologie.getId() %>">
                                <%= posologie.getLibelle() %>
                            </option>
                            <% } %>
                        </select>
                    </label>
                </div>

                <div class="field">
                    <label>Durée (jours)
                        <input name="durees" type="number" min="1" step="1" required>
                    </label>
                </div>

                <button class="supprimer-ligne" type="button">Supprimer</button>
            </div>
        </template>

        <script>
            const ordonnanceLignes = document.getElementById("ordonnanceLignes");
            const modeleOrdonnanceLigne = document.getElementById("modeleOrdonnanceLigne");
            const nbLignesOrdonnance = document.getElementById("nbLignesOrdonnance");
            
            function mettreAJourNbLignes() {
                nbLignesOrdonnance.value = ordonnanceLignes.querySelectorAll(".ordonnance-ligne").length;
            }
            
            document.getElementById("ajouterLigne").addEventListener("click", () => {
                ordonnanceLignes.append(modeleOrdonnanceLigne.content.cloneNode(true));
                mettreAJourNbLignes();
            });
            
            ordonnanceLignes.addEventListener("click", (event) => {
                if (event.target.closest(".supprimer-ligne")) {
                    event.target.closest(".ordonnance-ligne").remove();
                    mettreAJourNbLignes();
                }
            });
            
            mettreAJourNbLignes();
        </script>
    </body>

</html>