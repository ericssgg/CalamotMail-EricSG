<%-- 
    Document   : index
    Created on : 23 ene 2026, 16:10:28
    Author     : eric
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />
<!DOCTYPE html>
<html>
    <head>
        <title>Calamot Bank</title>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <style>
            .hero-section{
                background-color: #f8f9fa;
                border-bottom: 1px solid #dee2e6;
            }
            .lang-btn {
                text-decoration: none;
                font-weight: bold;
            }
        </style>
    </head>
    <body>
        <div class="container mt-3">
            <div class="d-flex justify-content-end gap-2">
                <a href="?lang=ca" class="btn btn-sm btn-outline-primary lang-btn">CA</a>
                <a href="?lang=es" class="btn btn-sm btn-outline-primary lang-btn">ES</a>
            </div>
        </div>
        <div class="container text-center py-5">
            <div class="hero-section py-4 mb-5 rounded-3 shadow-sm">
                <i class="bi bi-envelope-paper-fill display-1 text-primary"></i>
                <h1>Calamot Mail</h1>
                <p class="lead mb-5"><fmt:message key="p.descripcio.principal.index"/></p>
            </div>
            <div class="row justify-content-center mb-5">
                <div class="col-lg-8">
                    <h2 class="h3 mb-4"><fmt:message key="h2.register.index"/></h2>
                    <p class="text-muted"><fmt:message key="index.descripcio.detallada"/></p>
                </div>
            </div>

            <div class="row justify-content-center gap-4">
                <!-- Botó de Registre (Acció Primària) -->
                <div class="col-md-4 card border-0 shadow-sm p-4">
                    <p class="fw-bold"><fmt:message key="pregunta.register.index"/></p>
                    <a href="register.jsp" class="btn btn-outline-primary btn-lg">
                        <i class="bi bi-person-plus"></i>  <fmt:message key="p.registre.boto.index"/>
                    </a>
                </div>
                <div class="col-md-4 card border-0 shadow-sm p-4">
                    <!-- Botó d'Iniciar Sessió (Acció Secundària) -->
                    <p class="fw-bold"><fmt:message key="pregunta.inicisesio.index"/></p>
                    <a href="login.jsp" class="btn btn-outline-primary btn-lg">
                        <i class="bi bi-box-arrow-in-right"></i> <fmt:message key="p.iniciarsesio.boto.index"/>
                    </a>
                </div>
            </div>
        </div>

        <!-- Inclou Bootstrap JS (al final del body, tal com es recomana) -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script> 
    </body>
</html>
