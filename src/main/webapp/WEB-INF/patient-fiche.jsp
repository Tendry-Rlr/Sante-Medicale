<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="modele.Patient" %>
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
                <link rel="stylesheet" href="<%= contextPath %>/css/patients.css">
            </head>

            <body>
                <main class="page">
                    <header class="page-header">
                        <h1>Fiche patient</h1>
                    </header>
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
                        <div class="actions details-actions">
                            <a class="button button-secondary" href="<%= contextPath %>/patients">Retour à
                                la liste</a>
                        </div>
                    </section>
                </main>
            </body>

            </html>