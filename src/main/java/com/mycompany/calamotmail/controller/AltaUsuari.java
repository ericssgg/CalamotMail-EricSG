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
import java.io.PrintWriter;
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
@WebServlet(name = "AltaUsuari", urlPatterns = {"/AltaUsuari"})
public class AltaUsuari extends HttpServlet {

    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Locale userLocale = (Locale) session.getAttribute("currentLocale");
        if (userLocale == null){
            userLocale = request.getLocale();
        }
        ResourceBundle traduccion = ResourceBundle.getBundle("com.mycompany.calamotmail.i18n.messages", userLocale);
        
        AnswerTO answer = new AnswerTO("", "", "");
        Gson gson = new Gson();
        
        try{
            String user = request.getParameter("user");
            String nom = request.getParameter("nom");
            String pass = request.getParameter("pass");
            String rol = request.getParameter("rol");
            
            boolean isAdmin = false;
            if(rol != null && rol.equals("admin")) {
                isAdmin = true;
            }
            
            String hashPass = PasswordUtils.hashPassword(pass);
            
            User u = new User(user, nom, hashPass, isAdmin);
            
            UserDAO.getInstance().insertUser(u);
            
            answer.setStatus("OK");
            answer.setMessage(traduccion.getString("message.register.success"));
            
        } catch (CalamotMailException | SQLException | ClassNotFoundException ex) {
            answer.setStatus("ERROR");
            
            if(ex.getMessage().contains("error.user.exists")){
                answer.setReference("user");
            }
            if(traduccion.containsKey(ex.getMessage())){
                answer.setMessage(traduccion.getString(ex.getMessage()));
            } else{
                answer.setMessage("Error: " + ex.getMessage());
            }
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
        return "Registrar Usuari";
    }

}
