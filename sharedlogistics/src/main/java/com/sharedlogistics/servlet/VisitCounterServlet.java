package com.sharedlogistics.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/VisitCounterServlet")
public class VisitCounterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        int visitCount = 0;
        Cookie[] cookies = request.getCookies();

        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("logiVisitCount".equals(c.getName())) {
                    try {
                        visitCount = Integer.parseInt(c.getValue());
                    } catch (NumberFormatException e) {
                        visitCount = 0;
                    }
                    break;
                }
            }
        }

        visitCount++;
        Cookie visitCookie = new Cookie("logiVisitCount", String.valueOf(visitCount));
        visitCookie.setMaxAge(24 * 60 * 60);
        response.addCookie(visitCookie);

        request.setAttribute("currentVisitCount", visitCount);
        request.getRequestDispatcher("visit_counter.jsp").forward(request, response);
    }
}
