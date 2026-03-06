<%-- 
    Document   : home
    Created on : 26 feb 2026, 16:35:26
    Author     : eric
--%>

<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="com.mycompany.calamotmail.model.Log"%>
<%@page import="com.mycompany.calamotmail.model.User"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>CalamotMail - Àrea Personal</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"> 

        <style>
            .custom-card {
                transition: transform 0.2s ease, shadow 0.2s ease;
            }
            .custom-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important;
            }
            .icon-circle {
                width: 60px;
                height: 60px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
            }
        </style>

    </head>


    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>
        <%
            User u = (User) session.getAttribute("user");
            String ultimoLog = (String) session.getAttribute("ultimoLog");
        %>

        <div class="container">
            <div class="alert alert-info p-4 mb-4 shadow-sm">
                <h2>Hola <%= u.getNom()%></h2>
                <p class="mb-0">
                    <%
                        if (ultimoLog == null || ultimoLog.isEmpty()) {
                    %> 
                    Ultim accés: No has iniciat sessió anteriorment.
                    <%
                    } else {
                    %> 
                    <fmt:message key="home.lastaccess"/> <%=  ultimoLog%>
                    <%
                        }
                    %>
            </div>
        </div>
        <div class="container mt-5">
            <div class="row g-4 text-center">
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm custom-card">
                        <div class="card-body d-flex flex-column align-items-center p-4">
                            <div class="icon-circle mb-3 bg-primary text-white">
                                <i class="bi bi-pencil-square fs-3"></i>
                            </div>
                            <h5 class="card-title fw-bold">Enviar Mail</h5>
                            <p class="card-text text-muted small"><fmt:message key="home.enviarmissatge.desc"/></p>
                            <a href="SendMessage" class="btn btn-outline-primary mt-auto px-4 rounded-pill">Redactar</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm custom-card">
                        <div class="card-body d-flex flex-column align-items-center p-4">
                            <div class="icon-circle mb-3 bg-info text-white">
                                <i class="bi bi-inbox fs-3"></i>
                            </div>
                            <h5 class="card-title fw-bold"><fmt:message key="home.inbox.title"/></h5>
                            <p class="card-text text-muted small"><fmt:message key="home.inbox.desc"/></p>
                            <a href="inbox.jsp" class="btn btn-outline-info mt-auto px-4 rounded-pill"><fmt:message key="home.inbox&enviats.btn"/></a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card h-100 border-0 shadow-sm custom-card">
                        <div class="card-body d-flex flex-column align-items-center p-4">
                            <div class="icon-circle mb-3 bg-success text-white">
                                <i class="bi bi-send fs-3"></i>
                            </div>
                            <h5 class="card-title fw-bold"><fmt:message key="home.enviats.title"/></h5>
                            <p class="card-text text-muted small"><fmt:message key="home.enviats.desc"/></p>
                            <a href="MissatgesEnviats" class="btn btn-outline-success mt-auto px-4 rounded-pill"><fmt:message key="home.inbox&enviats.btn"/></a>
                        </div>
                    </div>
                </div>
                <% if (u != null && u.isAdmin()) {%>
                <div class="row justify-content-center mt-3">

                <div class="col-md-4">
                    <div class="card border-warning mb-3 shadow-sm text-center py-2">
                        <div class="card-body">
                            <h5 class="card-title text-warning fw-bold mb-3"><fmt:message key="home.gestio.title"/></h5>
                            <a href="gestioUsuaris.jsp" class="btn btn-info text-white px-4 opacity-75"><fmt:message key="home.btn.gestio"/></a>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card border-warning mb-3 shadow-sm text-center py-2">
                        <div class="card-body">
                            <h5 class="card-title text-warning fw-bold mb-3"><fmt:message key="home.top.title"/></h5>
                            <a href="Ranking" class="btn btn-info text-white px-4 opacity-75">Ranking</a>
                        </div>
                    </div>
                </div>
            </div>
            <% }%>
        </div>
    </body>
</html>
