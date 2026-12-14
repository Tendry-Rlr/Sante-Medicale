<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.*, java.util.List" %>
<% Consultation consultation=(Consultation) request.getAttribute("consultation");
    String contextPath=request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Fiche d'un consultation</title>
        <link rel="stylesheet" href="<%= contextPath %>/css/style.css">
    </head>

    <body>
        <main class="page">
            <header class="page-header">
                <h1>Fiche consultation</h1>
            </header>
            <div class="actions details-actions">
                <a class="button button-secondary" href="<%= contextPath %>/patients">Retour à
                    la liste</a>
                </div>
                <section class="card">
                    <div class="patient-details">
                        <h3>Information</h3>
                        <p><strong>ID :</strong>
                            <%= consultation.getId() %>
                        </p>
                        <p><strong>Patient :</strong>
                            <%= consultation.getPatient().getNom() %>
                        </p>
                        <p><strong>Medecin :</strong>
                            <%= consultation.getMedecin().getNom() %>
                        </p>
                        <p><strong>Etablissement :</strong>
                            <%= consultation.getEtablissement().getLibelle() %> ans
                        </p>
                        <p><strong>Date de la consultation :</strong>
                            <%= consultation.getDaty() %>
                        </p>
                        <p><strong>Date de la consultation :</strong>
                            <%= consultation.getDaty() %>
                        </p>

                        <h3>Parametre</h3>
                        <p><strong>Temperature :</strong>
                            <%= consultation.getTemperature() %>
                        </p>

                        <p><strong>Tension :</strong>
                            <%= consultation.getTension() %>
                        </p>

                        <p><strong>Batement par minute :</strong>
                            <%= consultation.getBpm() %>
                        </p>

                        <p><strong>Poids :</strong>
                            <%= consultation.getPoids() %>
                        </p>

                    </div>

                    <h3>Ordonnance</h3>
                    <% List<OrdonnanceFille> ordonnances = (List<OrdonnanceFille>) consultation.getOrdonnance().getLignes();
                    if (ordonnances.size() == 0) { %>
                    <p class="empty-state">Aucun lignes pour l'ordonnance.</p>
                    <% } else { %>
                    <div class="table-wrap">
                        <table>
                            <thead>
                                <tr>
                                    <th scope="col">Id</th>
                                    <th scope="col">Medicament</th>
                                    <th scope="col">Posologie</th>
                                    <th scope="col">Duree (en jours)</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (int i=0; i < ordonnances.size(); i++) { %>
                                <tr>
                                    <td>
                                        <%= ordonnances.get(i).getId() %>
                                    </td>
                                    <td>
                                        <%= ordonnances.get(i).getMedicament().getLibelle() %>
                                    </td>
                                    <td>
                                        <%= ordonnances.get(i).getPosologie().getLibelle() %>
                                    </td>
                                    <td>
                                        <%= ordonnances.get(i).getDureeJours() %>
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