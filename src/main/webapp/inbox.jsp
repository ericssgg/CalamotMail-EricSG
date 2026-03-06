<%-- 
    Document   : inbox
    Created on : 5 mar 2026, 13:00:35
    Author     : eric
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />
<!DOCTYPE html>
<html lang="ca">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Safata d'entrada</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    </head>
    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>
        <div class="container mt-5 mb-5">
            <div class="card shadow-sm">
                <div class="card-header bg-secondary text-white">
                    <h4 class="mb-0"><i class="bi bi-inbox-fill me-2"></i><fmt:message key="inbox.title"/></h4>
                </div>

                <div class="card-body p-0 d-none" id="divTabla">
                    <table class="table table-hover mb-0 align-middle">
                        <thead class="table-light">
                            <tr>
                                <th class="ps-4"><fmt:message key="inbox.remitent"/></th>
                                <th><fmt:message key="sendMessage.assumpte"/></th>
                                <th><fmt:message key="inbox.data"/></th>
                                <th class="text-end pe-4"><fmt:message key="inbox.accions"/></th>
                            </tr>
                        </thead>
                        <tbody id="cuerpoTabla">
                        </tbody>
                    </table>
                </div>
                <div class="card-body text-center py-5 text-muted d-none" id="divVacio">
                    <i class="bi bi-inbox fs-1 d-block mb-3"></i>
                    <span class="fs-5"><fmt:message key="inbox.0mensajes"/></span>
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
                    url: 'Inbox',
                    type: 'GET',
                    dataType: 'json',
                    success: function (jsonData) {

                        if (!jsonData || jsonData.length === 0) {
                            $("#divTabla").addClass("d-none");
                            $("#divVacio").removeClass("d-none");
                        } else {
                            let html = "";

                            jsonData.forEach(function (mensaje) {

                                let id = mensaje.id;
                                let emisor = mensaje.emisor.username;
                                let subject = mensaje.assumpte;
                                let fecha = mensaje.dataHora;
                                
                                let claseNegreta = mensaje.llegit ? "" : "fw-bold";
                                
                                html += "<tr class='" + claseNegreta + "' id='fila-" + id + "'>";

                                html += "<td class='ps-4'><span class='badge rounded-pill text-bg-info text-white'>" + emisor + "</span></td>";

                                html += "<td>" + subject + "</td>";
                                html += "<td class='text-muted small'>" + fecha + "</td>";

                                html += "<td class='text-end pe-4'>";
                                html += "<div class='d-flex justify-content-end gap-2'>";
                                html += "<a href='ViewMessage?id=" + id + "' class='btn btn-sm btn-info text-white opacity-75 px-2 py-1' title='Veure missatge'><i class='bi bi-eye'></i></a> ";
                                html += "<button onclick='eliminarMensaje(" + id + ")' class='btn btn-sm btn-danger text-white opacity-75 px-2 py-1' title='Eliminar missatge'><i class='bi bi-trash'></i></button>";
                                html += "</div></td>";
                                html += "</tr>";
                            });
                            $("#cuerpoTabla").html(html);
                            $("#divVacio").addClass("d-none");
                            $("#divTabla").removeClass("d-none");
                        }
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                        console.error("Error cargando el JSON: " + textStatus);
                        alert("No se pudieron cargar los mensajes.");

                    }
                })
            }
            function eliminarMensaje(idMensaje) {
                var confirmacion = confirm("<fmt:message key='inbox.confirm'/>");

                if (confirmacion) {
                    $.ajax({
                        url: 'Inbox',
                        type: 'POST',
                        data: {id: idMensaje},
                        success: function (respuesta) {
                            if (respuesta.status === "OK") {
                                alert("<fmt:message key='inbox.alert'/>");
                                $("#fila-" + idMensaje).remove();

                                if ($("#cuerpoTabla tr").length === 0) {
                                    $("#divTabla").addClass("d-none");
                                    $("#divVacio").removeClass("d-none");
                                }
                            } else {
                                alert("Error: " + respuesta.message);
                            }
                        },
                        error: function () {
                            alert("Error al eliminar el missatge.");
                        }
                    });
                }
            }
        </script>
    </body>
</html>
