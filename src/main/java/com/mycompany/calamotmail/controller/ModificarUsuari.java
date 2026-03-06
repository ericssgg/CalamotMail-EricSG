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
@WebServlet(name = "ModificarUsuari", urlPatterns = {"/ModificarUsuari"})
public class ModificarUsuari extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nom_usuari = request.getParameter("nom_usuari");
        User u = null;
        try {
            if (nom_usuari != null && !nom_usuari.isEmpty()) {
                u = UserDAO.getInstance().getUserByUsername(nom_usuari);
            }
        } catch (SQLException | ClassNotFoundException | CalamotMailException ex) {
            System.out.println("ERROR: " + ex.getMessage());
        }
        if (u != null) {
            request.setAttribute("usuariEditar", u);
            request.getRequestDispatcher("modificarUsuari.jsp").forward(request, response);
        } else {
            response.sendRedirect("gestioUsuaris.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Locale userLocale = (Locale) session.getAttribute("currentLocale");
        String usuariActual = request.getParameter("nom_usuari");
        String accio = request.getParameter("accio");

        if (userLocale == null) {
            userLocale = request.getLocale();
        }

        ResourceBundle traduccion = ResourceBundle.getBundle("com.mycompany.calamotmail.i18n.messages", userLocale);

        AnswerTO answer = new AnswerTO("", "", "");
        Gson gson = new Gson();

        try {
            if ("updateAll".equals(accio)) {
                
                String newName = request.getParameter("newName");
                String newPass = request.getParameter("newPass");
                String rol = request.getParameter("rol");
                
                UserDAO.getInstance().canviarNom(usuariActual, newName);



                boolean isAdmin = false;
                if (rol != null && rol.equals("admin")) {
                    isAdmin = true;
                }
                UserDAO.getInstance().updateUserType(usuariActual, isAdmin);

                if (newPass != null && !newPass.trim().isEmpty()) {
                    String hashed = PasswordUtils.hashPassword(newPass);
                    UserDAO.getInstance().updateUserPass(usuariActual, hashed);
                }
            }
            response.sendRedirect("ModificarUsuari?nom_usuari=" + usuariActual + "&success=true");

        } catch (SQLException | ClassNotFoundException e) {
            response.sendRedirect("ModificarUsuari?nom_usuari=" + usuariActual + "&error=db");
        }
    }

    @Override
    public String getServletInfo() {
        return "Actualitzar";
    }

}
