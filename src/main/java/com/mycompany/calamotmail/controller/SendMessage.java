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
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.util.List;
import java.util.Locale;
import java.util.ResourceBundle;

/**
 *
 * @author eric
 */
@WebServlet(name = "SendMessage", urlPatterns = {"/SendMessage"})
public class SendMessage extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try{
            List <User> usersLlista = UserDAO.getInstance().getAllUsers();
            request.setAttribute("usuariosDisponibles", usersLlista);
            request.getRequestDispatcher("enviarMissatge.jsp").forward(request, response);
            
        } catch (SQLException | ClassNotFoundException ex) {
            
            response.sendRedirect("home.jsp?error=load_users");
        }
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
            User emisor = (User) session.getAttribute("user");
            String idReceptor = request.getParameter("receptor");
            String assumpte = request.getParameter("assumpte");
            String cos = request.getParameter("cos");

            User receptor = new User();
            receptor.setNom_usuari(idReceptor);
            Message m = new Message(emisor, receptor, assumpte, cos);

            UserDAO.getInstance().insertMissatge(m);
            UserDAO.getInstance().insertLogsMissatge(emisor.getNom_usuari());

            response.sendRedirect("SendMessage?success=message.sent.ok");
            
        } catch (SQLException | ClassNotFoundException ex) {
            
            response.sendRedirect("SendMessage?error=db");
        }
    }

    @Override
    public String getServletInfo() {
        return "Enviar Missatge";
    }

}
