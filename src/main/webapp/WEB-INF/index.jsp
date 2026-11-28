<%@page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <p>Menu</p>
    <ul>
        <li><a href="${pageContext.request.contextPath}/patients">Liste des patient</a></li>
        <li><a href="${pageContext.request.contextPath}/patients/form">Creer un nouveau patient</a></li>
    </ul>

</body>
</html>