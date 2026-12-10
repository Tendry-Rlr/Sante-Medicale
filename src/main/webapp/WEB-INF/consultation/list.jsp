<%@page contentType="text/html; charset=UTF-8" %>
  <%@ page import="modele.Consultation, java.util.List" %>
    <!DOCTYPE html>
    <html lang="fr">

    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Liste des consultations</title>
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    </head>

    <body>
      <main class="page">
        <header class="page-header">
          <h1>Liste des consultations</h1>
          <a class="button" href="${pageContext.request.contextPath}/consultations/form">Faire une consultation</a>
        </header>
        <section class="card">
          <% List<Consultation> consultations = (List<Consultation>) request.getAttribute("consultations");
              if (consultations.size() == 0) { %>
              <p class="empty-state">Aucun consultation pour le moment.</p>
              <% } else { %>
                <div class="table-wrap">
                  <table>
                    <thead>
                      <tr>
                        <th scope="col">Id</th>
                        <th scope="col">Etablissement</th>
                        <th scope="col">Medecin</th>
                        <th scope="col">Date de naissance</th>
                        <th scope="col">Patient</th>
                        <th scope="col">Ordonnance</th>
                        <th scope="col">Actions</th>
                      </tr>
                    </thead>
                    <tbody>
                      <% for (int i=0; i < consultations.size(); i++) { %>
                        <tr>
                          <td>
                            <%= consultations.get(i).getId() %>
                          </td>
                          <td>
                            <%= consultations.get(i).getEtablissement().getLibelle() %>
                          </td>
                          <td>
                            <%= consultations.get(i).getMedecin().getNom() %>
                          </td>
                          <td>
                            <%= consultations.get(i).getDaty() %>
                          </td>
                          <td>
                            <%= consultations.get(i).getPatient().getNom() %>
                          </td>
                          <td>
                            <div class="table-actions">
                              <a class="button button-secondary"
                                href="<%= request.getContextPath() %>/consultations?id=<%= consultations.get(i).getId() %>">Voir</a>
                              <a class="button button-secondary"
                                href="<%= request.getContextPath() %>/consultations/updateForm?id=<%= consultations.get(i).getId() %>">Modifier</a>
                              <a class="button button-danger"
                                href="<%= request.getContextPath() %>/consultations/remove?id=<%= consultations.get(i).getId() %>">Supprimer</a>
                            </div>
                          </td>
                        </tr>
                        <% } %>
                    </tbody>
                  </table>
                </div>
                <% } %>
        </section>
      </main>
    </body>

    </html>