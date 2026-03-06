package com.mycompany.calamotmail.filter;

import java.io.IOException;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author eric
 */
@WebFilter(filterName = "AuthFilter", urlPatterns = {"/*"})
public class AuthFilter implements Filter {

    public void doFilter(ServletRequest request, ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        if (!uri.startsWith(contextPath + "/login") && !uri.startsWith(contextPath + "/Login") &&
            !uri.startsWith(contextPath + "/register") && !uri.startsWith(contextPath + "/Register") &&
            !uri.startsWith(contextPath + "/index") &&
            !uri.equals(contextPath + "/") && !uri.contains("/css/") && !uri.contains("/js/") && !uri.contains("/img/")) {
                
                if (session == null || session.getAttribute("user") == null) {
                // Bloqueamos y redirigimos
                httpResponse.sendRedirect(contextPath + "/login.jsp");
                return;
            }
        }
        chain.doFilter(request, response);
    }

}
