/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.calamotmail.controller;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSerializer;
import com.mycompany.calamotmail.dao.UserDAO;
import com.mycompany.calamotmail.model.AnswerTO;
import com.mycompany.calamotmail.model.Message;
import com.mycompany.calamotmail.model.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 *
 * @author eric
 */
@WebServlet(name = "Inbox", urlPatterns = {"/Inbox"})
public class Inbox extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Gson gson = new GsonBuilder()
                .registerTypeAdapter(LocalDateTime.class, (JsonSerializer<LocalDateTime>) (src, typeOfSrc, context) -> 
                        new JsonPrimitive(src.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"))))
                .create();
        String answerJson = "[]";

        try {
            HttpSession session = request.getSession();
            User u = (User) session.getAttribute("user");

            List<Message> llistaMissatges = UserDAO.getInstance().mostarMissatgesRebuts(u.getNom_usuari());

            answerJson = gson.toJson(llistaMissatges);

        } catch (SQLException | ClassNotFoundException ex) {
            System.out.println("❌ ERROR INBOX: " + ex.getMessage());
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

        AnswerTO answer = new AnswerTO("", "", "");
        Gson gson = new Gson();

        try {
            String idActual = request.getParameter("id");

            if (idActual != null && !idActual.isEmpty()) {
                int idMensaje = Integer.parseInt(idActual);

                UserDAO.getInstance().deleteMissatges(idMensaje);

                answer.setStatus("OK");
            } else {
                answer.setStatus("ERROR");
            }
        } catch (SQLException | ClassNotFoundException ex) {
            answer.setStatus("ERROR");
            answer.setMessage("Error de base de dades: " + ex.getMessage());
        } catch (NumberFormatException ex) {
            answer.setStatus("ERROR");
            answer.setMessage("Format d'ID incorrecte");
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
        return "Safata d'entrada";
    }

}
