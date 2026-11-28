<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Document</title>
    </head>

    <body>
        <h1>Formulaire</h1>

        <form
            action="${pageContext.request.contextPath}/fruit/save"
            method="post"
            enctype="multipart/form-data"
        >
            <p>
                Nom : <input type="text" name="nom" value="Pomme" /> Poids :
                <input type="text" name="poids" value="290" /> Nombre :
                <input type="number" name="nombre" value="12" />
            </p>
            <hr />

            <p>Description : <textarea name="description"></textarea></p>

            <p>Fichier : <input type="file" name="mapFile" /></p>
            <input type="submit" value="Enregister" />
        </form>
    </body>
</html>
