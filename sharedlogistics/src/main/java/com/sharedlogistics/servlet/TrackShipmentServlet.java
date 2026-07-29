package com.sharedlogistics.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.sharedlogistics.model.Shipment;
import com.sharedlogistics.util.DBUtil;

@WebServlet("/TrackShipmentServlet")
public class TrackShipmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String trackingId = request.getParameter("trackingId");

        if ("list".equalsIgnoreCase(action)) {
            List<Shipment> list = new ArrayList<>();
            try (Connection conn = DBUtil.getConnection()) {
                String sql = "SELECT * FROM shipments ORDER BY created_at DESC";
                try (PreparedStatement pstmt = conn.prepareStatement(sql);
                     ResultSet rs = pstmt.executeQuery()) {
                    while (rs.next()) {
                        Shipment s = new Shipment(
                            rs.getInt("id"),
                            rs.getString("tracking_id"),
                            rs.getString("sender_name"),
                            rs.getString("receiver_name"),
                            rs.getString("pickup_address"),
                            rs.getString("destination"),
                            rs.getDouble("weight"),
                            rs.getString("status"),
                            rs.getTimestamp("created_at")
                        );
                        list.add(s);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            request.setAttribute("shipmentList", list);
            request.getRequestDispatcher("delivery_list.jsp").forward(request, response);
        } else {
            Shipment shipment = null;
            if (trackingId != null && !trackingId.trim().isEmpty()) {
                try (Connection conn = DBUtil.getConnection()) {
                    String sql = "SELECT * FROM shipments WHERE tracking_id = ?";
                    try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
                        pstmt.setString(1, trackingId.trim());
                        try (ResultSet rs = pstmt.executeQuery()) {
                            if (rs.next()) {
                                shipment = new Shipment(
                                    rs.getInt("id"),
                                    rs.getString("tracking_id"),
                                    rs.getString("sender_name"),
                                    rs.getString("receiver_name"),
                                    rs.getString("pickup_address"),
                                    rs.getString("destination"),
                                    rs.getDouble("weight"),
                                    rs.getString("status"),
                                    rs.getTimestamp("created_at")
                                );
                            }
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            request.setAttribute("shipment", shipment);
            request.setAttribute("searchedTrackingId", trackingId);
            request.getRequestDispatcher("track_delivery.jsp").forward(request, response);
        }
    }
}
