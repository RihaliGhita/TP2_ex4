<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Test Age</title>
</head>
<body>
<h2>Vérification de l'âge</h2>

<!-- Formulaire -->
<form method="post">
    Entrez votre âge :
    <input type="number" name="age" required>
    <input type="submit" value="Tester">
</form>
<hr>

<!-- Récupérer l'âge -->
<c:set var="age" value="${param.age}" />

<!-- Vérifier que l'âge existe -->
<c:if test="${not empty age}">
    
    <!-- Condition : majeur -->
    <c:if test="${age >= 18}">
        <p style="color:green;">Majeur</p>
    </c:if>

    <!-- Condition : mineur -->
    <c:if test="${age < 18}">
        <p style="color:red;">Mineur</p>
    </c:if>

</c:if>

</body>
</html>