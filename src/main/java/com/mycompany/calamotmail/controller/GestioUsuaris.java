/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.calamotmail.controller;

import com.google.gson.Gson;
import com.mycompany.calamotmail.dao.UserDAO;
import com.mycompany.calamotmail.model.AnswerTO;
import com.mycompany.calamotmail.model.Message;
import com.mycompany.calamotmail.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.util.List;
import java.util.Locale;

/**
 *
 * @author eric
 */
@WebServlet(name = "GestioUsuaris", urlPatterns = {"/GestioUsuaris"})
public class GestioUsuaris extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        Gson gson = new Gson();

        String answerJson = "[]";

        try {
            List<User> llistaUsers = UserDAO.getInstance().getAllUsers();

            answerJson = gson.toJson(llistaUsers);
        } catch (SQLException | ClassNotFoundException ex) {
            System.out.println("ERROR:" + ex.getMessage());
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(answerJson);
        out.flush();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Locale userLocale = (Locale) session.getAttribute("currentLocale");
        AnswerTO answer = new AnswerTO("", "", "");
        Gson gson = new Gson();

        try {
            User usuariActual = (User) session.getAttribute("user");
            String usernameEliminat = request.getParameter("nom_usuari");

            if (usernameEliminat != null && !usernameEliminat.isEmpty()) {
                if (usernameEliminat.equals(usuariActual.getNom_usuari())) {
                    answer.setStatus("ERROR");
                    answer.setMessage("No et pots esborrar a tu mateix!");
                } else {
                    boolean teMissatges = UserDAO.getInstance().teMissatges(usernameEliminat);

                    if (teMissatges) {
                        answer.setStatus("ERROR");
                        answer.setMessage("No es pot esborrar l'usuari perquè té missatges enviats o rebuts.");

                    } else {
                        UserDAO.getInstance().deleteUsers(usernameEliminat);
                        answer.setStatus("OK");
                        answer.setMessage("Usuari eliminat correctament");
                    }

                }
            } else {
                answer.setStatus("ERROR");

            }
        } catch (SQLException | ClassNotFoundException ex) {
            answer.setStatus("ERROR");
            answer.setMessage("Error de BD: " + ex.getMessage());
        }

        String answerJson = gson.toJson(answer);

        response.setContentType(
                "application/json");
        response.setCharacterEncoding(
                "UTF-8");
        PrintWriter out = response.getWriter();

        out.print(answerJson);

        out.flush();
    }

    @Override
    public String getServletInfo() {
        return "Gestio Usuaris";
    }

}
