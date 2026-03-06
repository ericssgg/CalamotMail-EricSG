<%@page import="com.mycompany.calamotmail.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />

<%
    // Recuperamos el usuario que nos ha mandado el Servlet (el doGet)
    User u = (User) request.getAttribute("usuariEditar");
    
    // Si entran de golpe sin pasar por el Servlet, los echamos
    if (u == null) {
        response.sendRedirect("gestioUsuaris.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="ca">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Modificar Usuari</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    </head>
    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>

        <div class="container mt-5 mb-5">
            <div class="row justify-content-center">
                <div class="col-md-6 col-lg-5">
                    
                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-secondary text-white py-3">
                            <h5 class="mb-0 fw-semibold">Modificar Usuari</h5>
                        </div>
                        
                        <div class="card-body p-4">
                            <form action="ModificarUsuari" method="POST">
                                <input type="hidden" name="accio" value="updateAll">
                                <input type="hidden" name="nom_usuari" value="<%= u.getNom_usuari() %>">
                                
                                <div class="mb-3">
                                    <label class="form-label text-dark fw-bold small">Nom d'usuari</label>
                                    <input type="text" class="form-control text-muted" value="<%= u.getNom_usuari() %>" readonly>
                                    <div class="form-text small text-muted">No es pot modificar.</div>
                                </div>

                                <div class='mb-3'>
                                    <label class="form-label text-dark fw-bold small">Nom</label>
                                    <input type="text" name="newName" class="form-control" value="<%= u.getNom() %>" required>
                                </div>
                               <div class="mb-3">
                                    <label class="form-label text-dark fw-bold small">Tipus d'usuari</label>
                                    <select name="rol" class="form-select">
                                        <% if (u.isAdmin()) { %>
                                            <option value="usuari">Usuari</option>
                                            <option value="admin" selected>Admin</option>
                                        <% } else { %>
                                            <option value="usuari" selected>Usuari</option>
                                            <option value="admin">Admin</option>
                                        <% } %>
                                    </select>
                                </div>
                                
                                <div class="mb-4">
                                    <label class="form-label text-dark fw-bold small">Nova contrasenya</label>
                                    <input type="password" name="newPass" class="form-control" placeholder="En blanc si no es vol canviar">
                                </div>
                                
                                <div class="d-flex justify-content-between mt-4">
                                    <a href="gestioUsuaris.jsp" class="btn btn-outline-secondary px-4">Tornar</a>
                                    <button type="submit" class="btn text-white px-4 fw-semibold opacity-75" style="background-color: #5bc0de;">
                                        <i class="bi bi-box-arrow-in-down me-1"></i> Guardar canvis
                                    </button>
                                </div>

                            </form>
                        </div>
                    </div>
                    
                </div> 
            </div> 
        </div>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    </body>
</html>