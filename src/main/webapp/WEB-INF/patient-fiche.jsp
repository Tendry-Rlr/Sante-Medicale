<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.*, java.util.List" %>
<% Patient patient=(Patient) request.getAttribute("patient"); String contextPath=request.getContextPath();
    String nom=(patient !=null && patient.getNom() !=null) ? patient.getNom() : "" ; String prenom=(patient
    !=null && patient.getPrenom() !=null) ? patient.getPrenom() : "" ; String dateNaissance=(patient !=null &&
    patient.getDateNaissanceStr() !=null) ? patient.getDateNaissanceStr() : "" ; String
genre=patient.getGenre(); String imageQR=(String) request.getAttribute("qrcodeSrc"); %>
<!DOCTYPE html>
<html lang="fr">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Fiche d'un patient</title>
        <link rel="stylesheet" href="<%= contextPath %>/css/style.css">
    </head>

    <body>
        <main class="page">
            <header class="page-header">
                <h1>Fiche patient</h1>
            </header>
            <div class="actions details-actions">
                <a class="button button-secondary" href="<%= contextPath %>/patients">Retour à
                    la liste</a>
                </div>
                <section class="card">
                    <div class="patient-details">
                        <p><strong>Nom :</strong>
                            <%= nom %>
                        </p>
                        <p><strong>Prénom :</strong>
                            <%= prenom %>
                        </p>
                        <p><strong>Genre :</strong>
                            <%= genre %>
                        </p>
                        <p><strong>Âge :</strong>
                            <%= patient.getAge() %> ans
                        </p>
                        <p><strong>Date de naissance :</strong>
                            <%= dateNaissance %>
                        </p>
                        <% if (imageQR !=null && !imageQR.equals("")) { %>
                        <img class="qr-code" src="<%= imageQR %>" alt="QR code du patient non généré">
                        <% } else { %>
                        <p class="empty-state">QR Code non généré</p>
                        <% } %>

                    </div>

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