<%-- 
    Document   : enviats
    Created on : 1 mar 2026, 21:33:41
    Author     : eric
--%>

<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.calamotmail.model.Message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    </head>
    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>
        <div class="container mt-5">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">
                    <h4 class="mb-0"><i class="bi bi-send-fill me-2"></i><fmt:message key='enviats.h4'/></h4>
                </div>
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-4"><fmt:message key='enviar.destinatari'/></th>
                                <th><fmt:message key='sendMessage.assumpte'/></th>
                                <th class="text-end pe-4"><fmt:message key='inbox.data'/></th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<Message> enviats = (List<Message>) request.getAttribute("missatgesEnviats");

                                DateTimeFormatter formato = DateTimeFormatter.ofPattern("dd-MM-yyyy, HH:mm");

                                if (enviats != null  && !enviats.isEmpty()) {
                                    for (Message m : enviats) {
                            %>
                            <tr>
                                <td class="align-middle ps-4">
                                    <span class="badge rounded-pill text-bg-info text-white">
                                        <%= m.getReceptor().getNom_usuari()%>
                                    </span>
                                </td>
                                <td class="align-middle">
                                        <%= m.getAssumpte()%>
                                </td>
                                <td class="align-middle text-end pe-4 text-muted small">
                                        <%= m.getDataHora().format(formato)%>
                                </td>
                            </tr>

                            <%
                                }
                            } else {
                            %>
                            <tr>
                                <td colspan="3" class="text-center py-5 text-muted">
                                    <i class="bi bi-inbox fs-1 d-block mb-3"></i>
                                    Encara no has enviat cap missatge.
                                </td>
                            </tr>
                            <%
                                }
                            %>

                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>
