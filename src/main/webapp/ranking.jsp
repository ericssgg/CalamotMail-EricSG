<%-- 
    Document   : ranking
    Created on : 6 mar 2026, 13:42:15
    Author     : eric
--%>

<%@page import="com.mycompany.calamotmail.model.RankingTO"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages"/>
<!DOCTYPE html>
<html>
    <head>
        <title>Ranking</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    </head>
    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>

        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-8">
                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-secondary text-white py-3">
                            <h5 class="mb-0"><i class="bi bi-trophy-fill me-2"></i><fmt:message key="ranking.h5"/></h5>
                        </div>
                        <div class="card-body p-0">
                            <table class="table table-hover mb-0">
                                <thead class="table-light">
                                    <tr>
                                        <th class="ps-4"><fmt:message key="ranking.posicio"/></th>
                                        <th><fmt:message key="gestio.nom.usuari"/></th>
                                        <th class="text-center pe-4"><fmt:message key="ranking.missatges"/></th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%  List<RankingTO> ranking = (List<RankingTO>) request.getAttribute("ranking");
                                        int p = 1;
                                        for (RankingTO r : ranking) {
                                    %>
                                    <tr class="align.middle">
                                        <td class="ps-4 fw-bold text-muted">#<%= p++%></td>
                                        <td>
                                            <span class="fw-semibold"><%= r.getNomReal()%></span> 
                                            <span class="text-muted small">(@<%= r.getNomUsuari()%>)</span>
                                        </td>
                                        <td class="text-center pe-4">
                                            <span class="badge rounded-pill bg-info text-dark opacity-75 px-3 py-2">
                                                <%= r.getTotalMissatges()%>
                                            </span>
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
            </div>
        </div>
    </body>
</html>
