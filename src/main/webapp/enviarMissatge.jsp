<%-- 
    Document   : enviarMissatge
    Created on : 1 mar 2026, 21:32:39
    Author     : eric
--%>

<%@page import="com.mycompany.calamotmail.dao.UserDAO"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.calamotmail.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Redactar Missatge</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    </head>
    <body class="big-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>

        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="card shadow-sm">
                        <div class="card-header bg-primary text-white">
                            <h4 class="mb-0"><i class="bi bi-pencil-square me-2"></i><fmt:message key='enviar.h4'/></h4>
                        </div>
                        <div class="card-body p-4">

                            <form action="SendMessage" method="POST">

                                <div class="mb-3">
                                    <label class="form-label fw-bold"><fmt:message key='enviar.destinatari'/></label>
                                    <select name="receptor" class="form-select" required>
                                        <option value="" disabled selected>Selecciona un usuari...</option>
                                        <%
                                            List<User> usersLlista = (List<User>) request.getAttribute("usuariosDisponibles");
                                            User userlogged = (User) session.getAttribute("user");

                                            if (usersLlista != null) {
                                                for (User destinatari : usersLlista) {
                                                    if (!destinatari.getNom_usuari().equals(userlogged.getNom_usuari())) {
                                        %>
                                        <option value="<%=destinatari.getNom_usuari()%>">
                                            <%=destinatari.getNom()%> (<%=destinatari.getNom_usuari()%>)
                                        </option>
                                        <%
                                                    }
                                                }
                                            }
                                        %>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-bold"><fmt:message key='sendMessage.assumpte'/></label>
                                    <input type="text" name="assumpte" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label fw-bold"><fmt:message key='enviar.missatge'/></label>
                                    <textarea name="cos" class="form-control" rows="5" required></textarea>
                                </div>
                                <div class="d-flex justify-content-between">
                                    <button type="submit" class="btn btn-primary rounded-pill px-4">Enviar</button>
                                </div>
                            </form>
                                    
                            <%
                                String success = request.getParameter("success");

                                if (success != null) {
                            %>
                            <div class="alert alert-success alert-dismissible fade show mb-4 mt-4" role="alert">
                                <i class="bi bi-check-circle-fill me-2"></i>
                                <fmt:message key="<%= success%>" />
                                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                            </div>
                            <%
                                }
                            %>
                        </div>
                        </body>
                        </html>
