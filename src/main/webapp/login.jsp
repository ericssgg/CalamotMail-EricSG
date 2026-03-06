<%-- 
    Document   : login
    Created on : 18 feb 2026, 18:48:33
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

        <title><fmt:message key="title.login"/></title>
    </head>
    <body class="bg-light">
        <div class="container mt-3">
            <div class="d-flex justify-content-end gap-2 mb-4">
                <a href="?lang=ca" class="btn btn-sm btn-outline-secondary rounded-pill px-3 fw-semibold shadow-sm"><i class="bi bi-globe me-1"></i> CA</a>
                <a href="?lang=es" class="btn btn-sm btn-outline-secondary rounded-pill px-3 fw-semibold shadow-sm"><i class="bi bi-globe me-1"></i> ES</a>
            </div>

            <div class="row justify-content-center">
                <div class="col-md-8 col-lg-5 card shadow p-5 border-0 rounded-4">

                    <header class="text-center mb-4">
                        <div class="mb-3">
                            <i class="bi bi-envelope-at-fill text-primary" style="font-size: 3rem;"></i>
                        </div>
                        <h2 class="text-primary fw-bold mb-2"><fmt:message key="h2.login.title"/></h2>
                        <p class="text-muted small"><fmt:message key="login.desc"/></p>
                    </header>

                    <form id="formLogin">
                        <div class="mb-3">
                            <label class="form-label text-secondary fw-semibold small"><i class="bi bi-person-fill me-1"></i><fmt:message key="gestio.nom.usuari"/></label>
                            <input type="text" id="user" class="form-control form-control-lg bg-light border-light-subtle" required>
                            <div id="userError" class="error-text text-danger small mt-1 fw-semibold" style="display:none;"></div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label text-secondary fw-semibold small"><i class="bi bi-shield-lock-fill me-1"></i><fmt:message key="login.contrasenya"/></label>
                            <input type="password" id="pass" class="form-control form-control-lg bg-light border-light-subtle" required>
                            <div id="passError" class="error-text text-danger small mt-1 fw-semibold" style="display:none;"></div>
                        </div>

                        <div class="d-grid gap-3 mt-2">
                            <button type="button" id="btnLogin" class="btn btn-primary btn-lg rounded-pill fw-bold shadow-sm">
                                <fmt:message key="btn.login.submit"/><i class="bi bi-box-arrow-in-right ms-1"></i>
                            </button>

                            <div class="d-flex align-items-center my-2">
                                <hr class="flex-grow-1 text-muted">
                                <span class="mx-3 text-muted small fw-semibold"><fmt:message key="login.o.be"/></span>
                                <hr class="flex-grow-1 text-muted">
                            </div>

                            <div class="text-center">
                                <p class="text-muted small mb-2"><fmt:message key="login.no.compte"/></p>
                                <a href="register.jsp" class="btn btn-outline-secondary rounded-pill w-100 fw-semibold">
                                    <i class="bi bi-person-plus-fill me-1"></i><fmt:message key="p.registre.boto.index"/>
                                </a>
                            </div>
                        </div>

                        <div id="resposta" class="mt-3 text-center fw-bold"></div>
                    </form>
                </div>
            </div>
        </div>
        <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
        <script>
            $(document).ready(function () {
                $('#btnLogin').click(function () {
                    var user = $('#user').val();
                    var pass = $('#pass').val();
                    $('.error-text').hide();
                    $('.form-control').removeClass('is-invalid');
                    $('#resposta').text("");
                    $.ajax({
                        type: 'POST',
                        url: 'LoginUser',
                        data: {
                            user: user,
                            pass: pass
                        },
                        dataType: 'json',
                        success: function (result) {
                            if (result.status === "OK") {
                                $('#resposta').text(result.message);
                                $('#resposta').css('color', 'green');
                                setTimeout(function () {
                                    window.location.href = "home.jsp";
                                }, 1000);
                            } else {
                                if (result.reference === "user") {
                                    $('#userError').text(result.message).show();
                                    $('#user').addClass('is-invalid');
                                } else if (result.reference === "pass") {
                                    $('#passError').text(result.message).show();
                                    $('#pass').addClass('is-invalid');
                                } else {
                                    $('#resposta').text(result.message).css('color', 'red');
                                }
                            }
                        },
                        error: function (jqXHR, textStatus) {
                            console.log("Error AJAX: " + textStatus);
                            $('#resposta').text("Error de xarxa o servidor").css('color', 'red');
                        }

                    });

                });
            });

        </script>

    </body>
</html>
