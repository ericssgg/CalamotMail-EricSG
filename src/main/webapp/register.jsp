<%-- 
    Document   : register
    Created on : 18 feb 2026, 18:48:12
    Author     : eric
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<fmt:setBundle basename="com.mycompany.calamotmail.i18n.messages" />

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

        <title><fmt:message key="title.register"/></title>
    </head>
    <body class="bg-light">
        <div class="container mt-3">
            <div class="d-flex justify-content-end gap-2 mb-4">
                <a href="?lang=ca" class="btn btn-sm btn-outline-secondary rounded-pill px-3 fw-semibold shadow-sm"><i class="bi bi-globe me-1"></i> CA</a>
                <a href="?lang=es" class="btn btn-sm btn-outline-secondary rounded-pill px-3 fw-semibold shadow-sm"><i class="bi bi-globe me-1"></i> ES</a>
            </div>
            
            <div class="row justify-content-center">
                <div class="col-md-5 card shadow p-4 border-0 rounded-4">
                    
                    <header class="text-center mb-4">
                        <div class="mb-3">
                            <i class="bi bi-person-plus text-primary" style="font-size: 3rem;"></i>
                        </div>
                        <h2 class='text-primary fw-bold mb-2'><fmt:message key="h2.register.register.jsp"/></h2>
                        <p class='text-muted small'><fmt:message key="register.desc"/></p>
                    </header>

                    <form id="formRegister">
                        
                        <div class="mb-3">
                            <label class="form-label text-secondary fw-semibold small"><i class="bi bi-person-fill me-1"></i><fmt:message key="register.nom.usuari"/></label>
                            <input type="text" id="user" class="form-control form-control-lg bg-light border-light-subtle" maxlength="10" required>
                            <div id="userError" class="error-text text-danger small mt-1 fw-semibold" style="display:none;"></div>
                        </div>

                        <div class='mb-3'>
                            <label class="form-label text-secondary fw-semibold small"><i class="bi bi-card-text me-1"></i><fmt:message key="profile.nom.a.mostrar"/></label>
                            <input type="text" id="nom" class="form-control form-control-lg bg-light border-light-subtle" maxlength="50" required>
                        </div>
                        
                        <div class="mb-3">
                            <label class="form-label text-secondary fw-semibold small"><i class="bi bi-shield-lock-fill me-1"></i><fmt:message key="register.contrasenya"/></label>
                            <input type="password" id="pass" class="form-control form-control-lg bg-light border-light-subtle" maxlength="10" required>
                        </div>
                        
                        <div class="mb-4">
                            <label class="form-label text-secondary fw-semibold small"><i class="bi bi-check-circle-fill me-1"></i><fmt:message key="profile.verificar.contrasenya"/></label>
                            <input type="password" id="pass2" class="form-control form-control-lg bg-light border-light-subtle" maxlength="10" required>
                            <div id="passError" class="error-text text-danger small mt-1 fw-semibold" style="display:none;"><fmt:message key="error.coincidencia.password"/></div>
                        </div>
                        
                        <div class="d-grid gap-3 mt-2">
                            <button type="button" id="btnRegister" class="btn btn-primary btn-lg rounded-pill fw-bold shadow-sm">
                                <fmt:message key="p.registre.boto.index"/> <i class="bi bi-arrow-right-circle-fill ms-1"></i>
                            </button>
                            <a href="index.jsp" class="text-decoration-none text-secondary text-center small fw-semibold">
                                <i class="bi bi-arrow-left me-1"></i><fmt:message key="register.tornar.enrere"/>
                            </a>
                            <div id="resposta" class="mt-2 text-center fw-bold"></div>
                        </div>

                    </form>
                </div> 
            </div> 
        </div>

        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
        <script>

            $(document).ready(function () {
                $('#pass, #pass2').on('keyup', function () {
                    if ($('#pass').val() !== $('#pass2').val() && $('#pass2').val() !== "") {
                        $('#passError').show();
                    } else {
                        $('#passError').hide();
                    }
                });

                $('#btnRegister').click(function () {
                    var user = $('#user').val();
                    var nom = $('#nom').val();
                    var pass = $('#pass').val();
                    var pass2 = $('#pass2').val();

                    $('.error-text').hide();
                    $('#resposta').text("");

                    if (pass !== pass2) {
                        $('#passError').show();
                        $('#pass2').addClass('is-invalid');
                    } else {
                        $.ajax({
                            type: 'POST',
                            data: {user: user, nom: nom, pass: pass},
                            dataType: "json",
                            url: 'RegisterUser',
                            success: function (result) {
                                if (result.status === "OK") {
                                    $('#resposta').text(result.message);
                                    $('#resposta').css('color', 'green');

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
                                console.log(textStatus);
                            }
                        });
                    }
                });
            });
        </script>
    </body>
</html>