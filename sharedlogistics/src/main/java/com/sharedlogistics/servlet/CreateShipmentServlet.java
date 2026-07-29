package com.sharedlogistics.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.UUID;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.sharedlogistics.util.DBUtil;

@WebServlet("/CreateShipmentServlet")
public class CreateShipmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String senderName = request.getParameter("senderName");
        String receiverName = request.getParameter("receiverName");
        String pickupAddress = request.getParameter("pickupAddress");
        String destination = request.getParameter("destination");
        String weightStr = request.getParameter("weight");
        String status = request.getParameter("status");

        if (status == null || status.trim().isEmpty()) {
            status = "IN_TRANSIT";
        }

        double weight = 2.5;
        try {
            if (weightStr != null && !weightStr.trim().isEmpty()) {
                weight = Double.parseDouble(weightStr);
            }
        } catch (NumberFormatException e) {
            weight = 2.5;
        }

        String trackingId = "LOGI-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO shipments (tracking_id, sender_name, receiver_name, pickup_address, destination, weight, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
            try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                pstmt.setString(1, trackingId);
                pstmt.setString(2, senderName);
                pstmt.setString(3, receiverName);
                pstmt.setString(4, pickupAddress);
                pstmt.setString(5, destination);
                pstmt.setDouble(6, weight);
                pstmt.setString(7, status);
                pstmt.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("TrackShipmentServlet?action=list");
    }
}
