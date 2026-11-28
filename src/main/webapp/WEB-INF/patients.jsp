<%@page contentType="text/html; charset=UTF-8" %>
  <%@ page import="modele.Patient, java.util.List" %>
    <!DOCTYPE html>
    <html lang="fr">

    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Liste des patients</title>
      <link rel="stylesheet" href="${pageContext.request.contextPath}/css/patients.css">
    </head>

    <body>
      <main class="page">
        <header class="page-header">
          <h1>Liste des patients</h1>
          <a class="button" href="${pageContext.request.contextPath}/patients/form">Ajouter un patient</a>
        </header>
        <section class="card">
          <% List<Patient> patients = (List<Patient>) request.getAttribute("patients");
              if (patients.size() == 0) { %>
              <p class="empty-state">Aucun patient pour le moment.</p>
              <% } else { %>
                <div class="table-wrap">
                  <table>
                    <thead>
                      <tr>
                        <th scope="col">Id</th>
                        <th scope="col">Nom</th>
                        <th scope="col">Prénom</th>
                        <th scope="col">Date de naissance</th>
                        <th scope="col">Genre</th>
                        <th scope="col">Actions</th>
                      </tr>
                    </thead>
                    <tbody>
                      <% for (int i=0; i < patients.size(); i++) { %>
                        <tr>
                          <td>
                            <%= patients.get(i).getId() %>
                          </td>
                          <td>
                            <%= patients.get(i).getNom() %>
                          </td>
                          <td>
                            <%= patients.get(i).getPrenom() %>
                          </td>
                          <td>
                            <%= patients.get(i).getDateNaissance() %>
                          </td>
                          <td>
                            <%= patients.get(i).getGenre()%>
                          </td>
                          <td>
                            <div class="table-actions">
                              <a class="button button-secondary"
                                href="<%= request.getContextPath() %>/patients?id=<%= patients.get(i).getId() %>">Voir</a>
                              <a class="button button-secondary"
                                href="<%= request.getContextPath() %>/patients/updateForm?id=<%= patients.get(i).getId() %>">Modifier</a>
                              <a class="button button-danger"
                                href="<%= request.getContextPath() %>/patients/remove?id=<%= patients.get(i).getId() %>">Supprimer</a>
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