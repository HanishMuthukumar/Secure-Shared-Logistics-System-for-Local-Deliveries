package com.sharedlogistics.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteCookieServlet")
public class DeleteCookieServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String cookieName = request.getParameter("cookieName");
        
        if (cookieName != null && !cookieName.trim().isEmpty()) {
            Cookie killCookie = new Cookie(cookieName.trim(), "");
            killCookie.setMaxAge(0);
            killCookie.setPath(request.getContextPath());
            response.addCookie(killCookie);

            Cookie rootKill = new Cookie(cookieName.trim(), "");
            rootKill.setMaxAge(0);
            rootKill.setPath("/");
            response.addCookie(rootKill);
        }

        response.sendRedirect("cookie_manager.jsp?deleted=" + cookieName);
    }
}
