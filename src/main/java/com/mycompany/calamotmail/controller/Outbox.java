/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.calamotmail.controller;

import com.mycompany.calamotmail.dao.UserDAO;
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

/**
 *
 * @author eric
 */
@WebServlet(name = "MissatgesEnviats", urlPatterns = {"/MissatgesEnviats"})
public class Outbox extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try{
        
        HttpSession session = request.getSession();
        
        User u = (User) session.getAttribute("user");
        List<Message> llistaMissatges = UserDAO.getInstance().mostrarMissatgesEnviats(u.getNom_usuari());
        
        request.setAttribute("missatgesEnviats", llistaMissatges);
        
        request.getRequestDispatcher("enviats.jsp").forward(request, response);
        } catch(SQLException | ClassNotFoundException ex) {
            System.out.println("❌ ERROR: " + ex.getMessage());
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    public String getServletInfo() {
        return "Missatges Enviats";
    }

}
