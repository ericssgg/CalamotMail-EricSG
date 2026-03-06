/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.calamotmail.controller;

import com.mycompany.calamotmail.dao.UserDAO;
import com.mycompany.calamotmail.model.Log;
import com.mycompany.calamotmail.model.Message;
import com.mycompany.calamotmail.model.User;
import com.mysql.cj.Session;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 *
 * @author eric
 */
@WebServlet(name = "ViewMessage", urlPatterns = {"/ViewMessage"})
public class ViewMessage extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession();
        int id = Integer.parseInt(request.getParameter("id"));
        User u = (User) session.getAttribute("user");

        try {

            Message m = UserDAO.getInstance().getMessageById(id);

            if (m != null) {
                if (!m.isLlegit()) {
                    UserDAO.getInstance().marcarMissatgeALlegit(id);
                    
                    if (u != null) {
                        Log log1 = new Log(u.getNom_usuari(), "R", LocalDateTime.now());
                        UserDAO.getInstance().insertLogEntero(log1);
                    }
                }

                LocalDateTime dataHora = m.getDataHora();
                String dataFormatejada = "";

                if (dataHora != null) {
                    java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter.ofPattern("dd 'de' MMM. yyyy, HH:mm:ss");
                    dataFormatejada = dataHora.format(formatter);
                }
                request.setAttribute("missatge", m);
                request.setAttribute("dataFormatejada", dataFormatejada);

                request.getRequestDispatcher("viewMessage.jsp").forward(request, response);
            } else {
                response.sendRedirect("inbox.jsp");
            }
        } catch (SQLException | ClassNotFoundException | NumberFormatException ex) {
            response.sendRedirect("inbox.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    @Override
    public String getServletInfo() {
        return "Veure Missatge";
    }
}
