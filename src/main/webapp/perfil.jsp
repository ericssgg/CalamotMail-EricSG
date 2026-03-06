<%-- 
    Document   : perfil
    Created on : 28 feb 2026, 22:20:12
    Author     : eric
--%>

<%@page import="com.mycompany.calamotmail.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
<body class="bg-light">
    <%@include file="WEB-INF/JSPF/cabecera.jspf" %>

    <div class="container mt-4">
        <h1 class="mb-4"><fmt:message key="profile.title"/></h1>

        <%
            User u = (User) session.getAttribute("user");
        %>

        <div class="card shadow-sm mb-4">
            <div class="card-header bg-secondary text-white"><fmt:message key="profile.modificar.dades.personals.title"/></div>
            <div class="card-body">
                <form action="UpdateProfile" method="POST">
                    <div class="mb-3">
                        <label class="form-label"><fmt:message key="profile.nom.usuari"/></label>
                        <input type="text" class="form-control" value="<%=  u.getNom_usuari()%>" readonly>
                    </div>
                    <div class="mb-3">
                        <label class="form-label"><fmt:message key="profile.nom.a.mostrar"/></label>
                        <input type="text" name="newName" class="form-control" value="<%= u.getNom()%>" required>
                    </div>
                    <button type="submit" name="accio" value="updateName" class="btn btn-dark"><fmt:message key="profile.btn.update.name"/></button>
                </form>

            </div> 
        </div>

        <div class="card shadow-sm mb-4">
            <div class="card-header bg-secondary text-white"><fmt:message key="profile.seguretat.title"/></div>
                <div class="card-body">
                    <form action="UpdateProfile" method="POST">
                        <div class="mb-3">
                            <label class="form-label"><fmt:message key="profile.nova.contrasenya"/></label>
                            <input type="password" name="newPass" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label"><fmt:message key="profile.verificar.contrasenya"/></label>
                            <input type="password" name="confirmPass" class="form-control" required>
                        </div>
                        <button type="submit" name="accio" value="updatePass" class="btn btn-danger"><fmt:message key="profile.btn.actualitzar.contrasenya"/></button>
                    </form>
                </div>
            </div>
        </div>
</body>
</html>
