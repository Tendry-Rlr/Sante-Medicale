<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.Patient" %>
<%
    Patient patient = (Patient) request.getAttribute("patient");
    String contextPath = request.getContextPath();
    String nom = (patient != null && patient.getNom() != null) ? patient.getNom() : "";
    String prenom = (patient != null && patient.getPrenom() != null) ? patient.getPrenom() : "";
    String dateNaissance = (patient != null && patient.getDateNaissanceStr() != null)
            ? patient.getDateNaissanceStr()
            : "";
    String genre = patient.getGenre();
%>
<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modification d'un patient</title>
    <link rel="stylesheet" href="<%= contextPath %>/css/patients.css">
</head>

<body>
    <main class="page">
        <header class="page-header">
            <h1>Modifier un patient</h1>
        </header>
        <section class="card">
            <form action="<%= contextPath %>/patients/save" method="post">
                <% if (patient != null && patient.getId() != null) { %>
                    <input type="hidden" name="id" value="<%= patient.getId() %>">
                <% } %>
                <fieldset class="form-grid">
                    <div class="field">
                        <label for="nom">Nom</label>
                        <input id="nom" type="text" name="nom" value="<%= nom %>" required>
                    </div>
                    <div class="field">
                        <label for="prenom">Prénom</label>
                        <input id="prenom" type="text" name="prenom" value="<%= prenom %>" required>
                    </div>
                    <div class="field">
                        <label for="dateNaissance">Date de naissance</label>
                        <input id="dateNaissance" type="date" name="dateNaissance" value="<%= dateNaissance %>">
                    </div>
                    <div class="field">
                        <label for="genre">Genre</label>
                        <select id="genre" name="genre">
                            <option value="M" <%= "M".equals(genre) ? "selected" : "" %>>Masculin</option>
                            <option value="F" <%= "F".equals(genre) ? "selected" : "" %>>Féminin</option>
                        </select>
                    </div>
                </fieldset>
                <div class="actions">
                    <button type="submit">Mettre à jour</button>
                    <a class="button button-secondary" href="<%= contextPath %>/patients">Annuler</a>
                </div>
            </form>
        </section>
    </main>
</body>

</html>