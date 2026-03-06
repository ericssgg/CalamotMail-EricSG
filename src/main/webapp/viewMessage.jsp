<%-- 
    Document   : viewMessage
    Created on : 6 mar 2026, 12:29:08
    Author     : eric
--%>

<%@page import="com.mycompany.calamotmail.model.Message"%>
<%@page import="com.mycompany.calamotmail.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />
<%
    String dataFormatejada = (String) request.getAttribute("dataFormatejada");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lector de Missatges</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    </head>
    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>

        <div class="w-100 text-white py-3 mb-5" style="background-color: #6c757d;">
            <div class="container">
                <h5 class="mb-0">Lector de Missatges</h5>
            </div>
        </div>
        <%
            Message m = (Message) request.getAttribute("missatge");
        %>
        <div class="container mb-5">
            <div class="row justify-content-center">
                <div class="col-md-9 col-lg-8">

                    <div class="card shadow-sm border-0 rounded-3 overflow-hidden">

                        <div class="card-header border-0 p-4" style="background-color: #9bd3e1;">
                            <h3 class="fw-semibold text-secondary mb-2"><%= m.getAssumpte()%></h3>
                            <div class="small text-secondary fw-semibold" style="opacity: 0.85;">
                                De: <%= m.getEmisor().getNom_usuari()%> (<%= m.getEmisor().getNom()%>) | Data: <%= dataFormatejada%>
                            </div>
                        </div>

                        <div class="card-body p-4 bg-white">

                            <div class="border-start border-4 border-secondary ps-3 ms-2 mb-4 text-dark" style="min-height: 80px; opacity: 0.85;">
                                <%= m.getCos()%>
                            </div>

                            <div class="text-end mt-4">
                                <a href="inbox.jsp" class="btn text-white fw-semibold px-4" style="background-color:red; border-radius: 6px;">
                                    <i class="bi bi-arrow-left-circle me-1"></i> Tornar a la safata d'entrada
                                </a>
                            </div>

                        </div>
                    </div>

                </div>
            </div>
        </div>

        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    </body>
</html>
