<%-- 
    Document   : gestioUsuaris
    Created on : 5 mar 2026, 18:27:57
    Author     : eric
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />
<!DOCTYPE html>
<html lang="ca">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gestió d'usuaris</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    </head>
    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>
        <div class="container mt-5 mb-5">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white d-flex justify-content-between align-items-center">
                    <h4 class="mb-0"><i class="bi bi-inbox-fill me-2"></i>Gestió d'usuaris</h4>
                    <a href="altaUsuari.jsp" class="btn btn-sm btn-light text-dark text-decoration-none fw-semibold">
                        <i class="bi bi-plus-circle me-1"></i>Alta usuari
                    </a>
                </div>

                <div class="card-body p-0 d-none" id="divTabla">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-4"><fmt:message key="gestio.nom.usuari"/></th>
                                <th><fmt:message key="profile.nom.a.mostrar"/></th>
                                <th><fmt:message key="gestio.tipus"/></th>
                                <th class="text-end pe-4"><fmt:message key="inbox.accions"/></th>
                            </tr>
                        </thead>
                        <tbody id="cuerpoTablaUsuaris">
                        </tbody>
                    </table>
                </div>
                <div class="card-body text-center py-5 text-muted d-none" id="divVacio">
                    <i class="bi bi-inbox fs-1 d-block mb-3"></i>
                    <span class="fs-5"><fmt:message key="gestio.0Usuaris"/></span>
                </div>
            </div>
        </div>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
        <script>
            $(document).ready(function () {
                cargarMensajes();
            });
            function cargarMensajes() {
                $.ajax({
                    url: 'GestioUsuaris',
                    type: 'GET',
                    dataType: 'json',
                    success: function (jsonData) {

                        if (!jsonData || jsonData.length === 0) {
                            $("#divTabla").addClass("d-none");
                            $("#divVacio").removeClass("d-none");
                        } else {
                            let html = "";

                            jsonData.forEach(function (user) {

                                let nom_usuari = user.username;
                                let nom = user.name;
                                let isAdmin = user.admin;

                                html += "<tr id='fila-" + nom_usuari + "'>";

                                html += "<td class='ps-4 fw-bold'>" + nom_usuari + "</td>";

                                html += "<td class='ps-4'><span class='badge rounded-pill text-bg-info text-white'>" + nom + "</span></td>";

                                html += "<td>";
                                if (isAdmin === true) {
                                    html += "<span class='badge rounded-pill text-bg-info text-white opacity-75'>Admin</span>";
                                } else {
                                    html += "<span class='badge rounded-pill text-bg-secondary text-white opacity-75'>Usuari</span>";
                                }
                                html += "</td>";

                                html += "<td class='text-end pe-4'>";
                                html += "<div class='d-flex justify-content-end gap-2'>";
                                html += "<a href='ModificarUsuari?nom_usuari=" + nom_usuari + "' class='btn btn-sm btn-info text-white opacity-75 px-2 py-1' title='Editar usuari'><i class='bi bi-pencil-square'></i></a> ";
                                html += "<button onclick='eliminarUsuari(\"" + nom_usuari + "\")' class='btn btn-sm btn-danger text-white opacity-75 px-2 py-1' title='Eliminar usuari'><i class='bi bi-trash'></i></button>";
                                html += "</div></td>";
                                html += "</tr>";
                            });
                            $("#cuerpoTablaUsuaris").html(html);

                            $("#divTabla").removeClass("d-none");
                            $("#divVacio").addClass("d-none");
                        }
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                        console.error("Error cargando el JSON: " + textStatus);
                        alert("No se pudieron cargar los mensajes.");

                    }
                })
            }
            function eliminarUsuari(nom_usuari) {
                var confirmacion = confirm("<fmt:message key='gestio.confirm'/>");

                if (confirmacion) {
                    $.ajax({
                        url: 'GestioUsuaris',
                        type: 'POST',
                        data: {nom_usuari: nom_usuari},
                        success: function (respuesta) {
                            if (respuesta.status === "OK") {
                                alert("<fmt:message key='gestio.alert.ok'/>");
                                $("#fila-" + nom_usuari).remove();

                                if ($("#cuerpoTablaUsuaris tr").length === 0) {
                                    $("#divTabla").addClass("d-none");
                                    $("#divVacio").removeClass("d-none");
                                }
                            } else {
                                alert("Error: " + respuesta.message);
                            }
                        },
                        error: function () {
                            alert("Error al eliminar l'usuari.");
                        }
                    });
                }
            }
        </script>
    </body>
</html>
