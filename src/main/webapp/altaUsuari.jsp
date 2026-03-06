<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
        <title>Registrar Nou Usuari</title>
    </head>
    <body class="bg-light">
        <%@include file="WEB-INF/JSPF/cabecera.jspf" %>

        <div class="container mt-5 mb-5">
            <div class="row justify-content-center">
                <div class="col-md-6 col-lg-5">
                    
                    <div class="card shadow-sm border-0">
                        <div class="card-header bg-secondary text-white py-3">
                            <h5 class="mb-0 fw-semibold"><fmt:message key="alta.title" /></h5>
                        </div>
                        
                        <div class="card-body p-4">
                            <form id="formNewUser">
                                
                                <div class="mb-3">
                                    <label class="form-label text-secondary fw-semibold small"><fmt:message key="gestio.nom.usuari"/></label>
                                    <input type="text" id="user" class="form-control" maxlength="10" required>
                                    <div id="userError" class="error-text text-danger small mt-1 fw-semibold" style="display:none;"></div>
                                </div>

                                <div class='mb-3'>
                                    <label class="form-label text-secondary fw-semibold small"><fmt:message key="profile.nom.a.mostrar"/></label>
                                    <input type="text" id="nom" class="form-control" maxlength="50" required>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label text-secondary fw-semibold small"><fmt:message key="login.contrasenya"/></label>
                                    <input type="password" id="pass" class="form-control" maxlength="10" required>
                                </div>
                                
                                <div class="mb-4">
                                    <label class="form-label text-secondary fw-semibold small"><fmt:message key="alta.tipus.usuari"/>"</label>
                                    <select id="rol" class="form-select">
                                        <option value="usuari" selected>Usuari</option>
                                        <option value="admin">Administrador</option>
                                    </select>
                                </div>
                                
                                <div class="d-flex justify-content-between mt-4">
                                    <a href="gestioUsuaris.jsp" class="btn btn-outline-secondary px-4">Cancel·lar</a>
                                    <button type="button" id="btnCreate" class="btn btn-info text-white px-4 opacity-75 fw-semibold">
                                        Crear Usuari
                                    </button>
                                </div>
                                
                                <div id="resposta" class="mt-3 text-center fw-bold"></div>

                            </form>
                        </div>
                    </div>
                    
                </div> 
            </div> 
        </div>

        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
        <script>
            $(document).ready(function () {

                $('#btnCreate').click(function () {
                    var user = $('#user').val();
                    var nom = $('#nom').val();
                    var pass = $('#pass').val();
                    var rol = $('#rol').val();

                    $('.error-text').hide();
                    $('#user').removeClass('is-invalid');
                    $('#resposta').text("");

                    // Validamos que no haya campos vacíos
                    if(user === "" || nom === "" || pass === "") {
                        $('#resposta').text("Has d'omplir tots els camps.").css('color', 'red');
                        return;
                    }

                    $.ajax({
                        type: 'POST',
                        url: 'AltaUsuari', 
                        data: {
                            user: user, 
                            nom: nom, 
                            pass: pass,
                            rol: rol
                        },
                        dataType: "json",
                        success: function (result) {
                            if (result.status === "OK") {
                                $('#resposta').text(result.message).css('color', 'green');
                                $('#formNewUser')[0].reset();
                                
                                
                                setTimeout(function(){
                                    window.location.href = "gestioUsuaris.jsp";
                                }, 1500); //Redirigir de vuelta a la tabla tras 1.5 segundos para que salga el success y lo puedas ver

                            } else {
                                if (result.reference === "user") {
                                    $('#userError').text(result.message).show();
                                    $('#user').addClass('is-invalid');
                                } else {
                                    $('#resposta').text(result.message).css('color', 'red');
                                }
                            }
                        },
                        error: function (jqXHR, textStatus) {
                            console.log("Error AJAX: " + textStatus);
                            $('#resposta').text("Error de connexió.").css('color', 'red');
                        }
                    });
                });
            });
        </script>
    </body>
</html>