package com.sharedlogistics.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.sharedlogistics.bean.ShipmentBean;
import com.sharedlogistics.util.DBUtil;

@WebServlet("/QuickTrackAjaxServlet")
public class QuickTrackAjaxServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String trackingId = request.getParameter("trackingId");
        PrintWriter out = response.getWriter();

        if (trackingId == null || trackingId.trim().isEmpty()) {
            out.print("{\"found\": false, \"message\": \"Tracking ID is required.\"}");
            return;
        }

        ShipmentBean bean = null;

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "SELECT * FROM shipments WHERE tracking_id = ?";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, trackingId.trim());
                try (ResultSet rs = pstmt.executeQuery()) {
                    if (rs.next()) {
                        bean = new ShipmentBean(
                            rs.getString("tracking_id"),
                            rs.getString("sender_name"),
                            rs.getString("receiver_name"),
                            rs.getString("destination"),
                            rs.getString("status"),
                            "Within 24 Hours"
                        );
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (bean != null) {
            String json = String.format(
                "{\"found\": true, \"trackingNumber\": \"%s\", \"sender\": \"%s\", \"receiver\": \"%s\", \"destination\": \"%s\", \"status\": \"%s\", \"estimatedDelivery\": \"%s\"}",
                bean.getTrackingNumber(),
                bean.getSender(),
                bean.getReceiver(),
                bean.getDestination(),
                bean.getStatus(),
                bean.getEstimatedDelivery()
            );
            out.print(json);
        } else {
            out.print("{\"found\": false, \"message\": \"No package found for ID: " + trackingId + "\"}");
        }
    }
}
