/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/ServletListener.java to edit this template
 */
package com.mycompany.calamotmail.config;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;

/**
 * Web application lifecycle listener.
 *
 * @author eric
 */
public class AppConfigListener implements ServletContextListener {

     @Override
    public void contextInitialized(ServletContextEvent sce) {
          // Obtenim l'objecte conte-xt que representa tota l'aplicació
        ServletContext context = sce.getServletContext();
        context.setInitParameter(
            "jakarta.servlet.jsp.jstl.fmt.localizationContext", 
            "com.mycompany.exemplebancclase.i18n.messages" 
        );
 
 
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
