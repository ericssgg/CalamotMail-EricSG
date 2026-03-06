/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.calamotmail.controller;

import com.google.gson.Gson;
import com.mycompany.calamotmail.dao.UserDAO;
import com.mycompany.calamotmail.exception.CalamotMailException;
import com.mycompany.calamotmail.model.AnswerTO;
import com.mycompany.calamotmail.model.User;
import com.mycompany.calamotmail.utils.PasswordUtils;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.util.Locale;
import java.util.ResourceBundle;

/**
 *
 * @author eric
 */
@WebServlet(name = "UpdateProfile", urlPatterns = {"/UpdateProfile"})
public class UpdateProfile extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Locale userLocale = (Locale) session.getAttribute("currentLocale");
        User usuariActual = (User) session.getAttribute("user");
        String accio = request.getParameter("accio");

        if (userLocale == null) {
            userLocale = request.getLocale();
        }

        ResourceBundle traduccion = ResourceBundle.getBundle("com.mycompany.calamotmail.i18n.messages", userLocale);

        AnswerTO answer = new AnswerTO("", "", "");
        Gson gson = new Gson();

        try {
            if ("updateName".equals(accio)) {
                String newName = request.getParameter("newName");
                UserDAO.getInstance().canviarNom(usuariActual.getNom(), newName);
                usuariActual.setNom(newName);
            } else if ("updatePass".equals(accio)) {
                String p1 = request.getParameter("newPass");
                String p2 = request.getParameter("confirmPass");

                if (p1 == null || p1.isEmpty() || !p1.equals(p2)) {
                    throw new CalamotMailException("error.coincidencia.password");
                }
                String hashed = PasswordUtils.hashPassword(p1);
                UserDAO.getInstance().updateUserPass(usuariActual.getNom_usuari(), hashed);
            }
            response.sendRedirect("perfil.jsp?success=true");
        } catch (CalamotMailException ex) {
            response.sendRedirect("perfil.jsp?error=" + ex.getMessage());
        } catch (SQLException | ClassNotFoundException e) {
            response.sendRedirect("perfil.jsp?error=db");
        }
    }

    @Override
    public String getServletInfo() {
        return "Actualitzar";
    }

}
