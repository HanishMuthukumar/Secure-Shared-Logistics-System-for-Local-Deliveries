package com.sharedlogistics.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SessionTimeoutServlet")
public class SessionTimeoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(true);
        session.setMaxInactiveInterval(120); // 2 minutes (120 seconds)

        session.setAttribute("user", "LogiShare User");
        session.setAttribute("lastAccessTime", System.currentTimeMillis());

        request.getRequestDispatcher("timeout_demo.jsp").forward(request, response);
    }
}
