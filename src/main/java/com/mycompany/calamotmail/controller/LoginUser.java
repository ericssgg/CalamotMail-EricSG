/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.calamotmail.controller;

import com.google.gson.Gson;
import com.mycompany.calamotmail.dao.UserDAO;
import com.mycompany.calamotmail.exception.CalamotMailException;
import com.mycompany.calamotmail.model.AnswerTO;
import com.mycompany.calamotmail.model.Log;
import com.mycompany.calamotmail.model.User;
import com.mycompany.calamotmail.utils.PasswordUtils;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.PrintWriter;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.util.Locale;
import java.util.ResourceBundle;

/**
 *
 * @author eric
 */
@WebServlet(name = "LoginUser", urlPatterns = {"/LoginUser"})
public class LoginUser extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Locale userLocale = (Locale) session.getAttribute("currentLocale");
        if (userLocale == null) {
            userLocale = request.getLocale();
        }
        ResourceBundle traduccion = ResourceBundle.getBundle("com.mycompany.calamotmail.i18n.messages", userLocale);

        AnswerTO answer = new AnswerTO("", "", "");
        Gson gson = new Gson();

        try {
            String username = request.getParameter("user");
            String pass = request.getParameter("pass");

            User u = UserDAO.getInstance().getUserByUsername(username);

            if (!PasswordUtils.verifyPassword(pass, u.getPass())) {
                answer.setStatus("ERROR");
                answer.setReference("pass");
                answer.setMessage(traduccion.getString("error.pass.invalid"));
            } else {
                UserDAO.getInstance().insertLog(u.getNom_usuari());

                LocalDateTime penultimLog = UserDAO.getInstance().getLoginAnterior(u.getNom_usuari());
                String fechaFormateada = "";
                if (penultimLog != null) {
                    java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
                    fechaFormateada = penultimLog.format(formatter);
                }
                
                session.setAttribute("user", u);
                session.setAttribute("ultimoLog", fechaFormateada);
                answer.setStatus("OK");
                answer.setMessage(traduccion.getString("message.login.success"));
            }
        } catch (CalamotMailException ex) {
            answer.setStatus("ERROR");

            if (ex.getMessage().equals("error.user.notfound")) {
                answer.setReference("user");
            }

            if (traduccion.containsKey(ex.getMessage())) {
                answer.setMessage(traduccion.getString(ex.getMessage()));
            } else {
                answer.setMessage(ex.getMessage());
            }
        } catch (SQLException | ClassNotFoundException ex) {
            answer.setStatus("ERROR");
            answer.setMessage("Error de base de dades: " + ex.getMessage());
        }

        String answerJson = gson.toJson(answer);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        out.print(answerJson);
        out.flush();
    }

    @Override
    public String getServletInfo() {
        return "Iniciar Sessió";
    }

}
