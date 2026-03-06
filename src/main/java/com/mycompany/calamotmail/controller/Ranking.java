/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.calamotmail.controller;

import com.mycompany.calamotmail.dao.UserDAO;
import com.mycompany.calamotmail.model.RankingTO;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.SQLException;
import java.util.List;

/**
 *
 * @author eric
 */
@WebServlet(name = "Ranking", urlPatterns = {"/Ranking"})
public class Ranking extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try{
            List <RankingTO> llistaRanking = UserDAO.getInstance().getTop10();
            
            request.setAttribute("ranking", llistaRanking);
            
            request.getRequestDispatcher("ranking.jsp").forward(request, response);
            
        } catch(SQLException | ClassNotFoundException ex){
            System.out.println("ERROR: " + ex.getMessage());
            response.sendRedirect("inbox.jsp?error=ranking");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    @Override
    public String getServletInfo() {
        return "Top 10 enviadors";
    }

}
