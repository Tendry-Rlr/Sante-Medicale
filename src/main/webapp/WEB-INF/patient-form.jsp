<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un patient</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/patients.css">
</head>

<body>
    <main class="page">
        <header class="page-header">
            <h1>Ajouter un patient</h1>
        </header>
        <section class="card">
            <form action="${pageContext.request.contextPath}/patients/save" method="post">
                <fieldset class="form-grid">
                    <div class="field">
                        <label for="nom">Nom</label>
                        <input id="nom" type="text" name="nom" value="Alice">
                    </div>
                    <div class="field">
                        <label for="prenom">Prénom</label>
                        <input id="prenom" type="text" name="prenom" value="Rab">
                    </div>
                    <div class="field">
                        <label for="dateNaissance">Date de naissance</label>
                        <input id="dateNaissance" type="date" name="dateNaissance">
                    </div>
                    <div class="field">
                        <label for="genre">Genre</label>
                        <select id="genre" name="genre">
                            <option value="M">Masculin</option>
                            <option value="F">Féminin</option>
                        </select>
                    </div>
                </fieldset>
                <div class="actions">
                    <button type="submit">Enregistrer</button>
                    <a class="button button-secondary" href="${pageContext.request.contextPath}/patients">Annuler</a>
                </div>
            </form>
        </section>
    </main>
</body>

</html>