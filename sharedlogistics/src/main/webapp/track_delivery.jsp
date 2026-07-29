<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.sharedlogistics.model.Shipment" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Track Package - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('tracking.jpg') center/cover no-repeat; padding:20px; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.55); }
.container { position:relative; z-index:2; width:600px; max-width:90%; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); padding:35px; border-radius:15px; color:white; box-shadow:0 8px 32px rgba(0,0,0,0.4); border:1px solid rgba(255,255,255,0.2); }
h2 { text-align:center; margin-bottom:20px; font-size:32px; }
.search-box { display:flex; gap:10px; margin-bottom:25px; }
.search-box input { flex:1; padding:12px; border:none; border-radius:8px; outline:none; font-size:15px; background:rgba(255,255,255,0.9); color:#333; }
.search-box button { padding:12px 24px; border:none; border-radius:8px; background:#f39c12; color:white; cursor:pointer; font-size:15px; font-weight:bold; transition:0.3s; }
.search-box button:hover { background:#d68910; }
.result { background:rgba(0,0,0,0.3); padding:20px; border-radius:10px; border:1px solid rgba(255,255,255,0.1); margin-top:15px; }
.result p { margin:10px 0; font-size:15px; }
.status-tag { display:inline-block; padding:4px 12px; border-radius:12px; background:#00ff88; color:#111; font-weight:bold; font-size:13px; }
.nav-links { display:flex; justify-content:space-between; margin-top:20px; font-size:14px; }
.nav-links a { color:#ddd; text-decoration:none; }
.nav-links a:hover { color:#f39c12; }
</style>
</head>
<body>

<div class="container">
    <h2>Track Package</h2>

    <form action="TrackShipmentServlet" method="get">
        <div class="search-box">
            <input type="text" name="trackingId" placeholder="Enter Registration ID" value="<%= request.getAttribute("searchedTrackingId") != null ? request.getAttribute("searchedTrackingId") : "" %>" required>
            <button type="submit">Track</button>
        </div>
    </form>

    <%
        Shipment s = (Shipment) request.getAttribute("shipment");
        String searchedId = (String) request.getAttribute("searchedTrackingId");
        if (s != null) {
    %>
        <div class="result">
            <p><strong>Tracking Number:</strong> <%= s.getTrackingId() %></p>
            <p><strong>Sender:</strong> <%= s.getSenderName() %></p>
            <p><strong>Receiver:</strong> <%= s.getReceiverName() %></p>
            <p><strong>Pickup Address:</strong> <%= s.getPickupAddress() %></p>
            <p><strong>Destination:</strong> <%= s.getDestination() %></p>
            <p><strong>Status:</strong> <span class="status-tag"><%= s.getStatus() %></span></p>
        </div>
    <% } else if (searchedId != null) { %>
        <div class="result" style="border-color:#ff6b6b;">
            <p style="color:#ff6b6b;">✖ No package record found for Registration ID: <strong><%= searchedId %></strong></p>
        </div>
    <% } %>

    <div class="nav-links">
        <a href="TrackShipmentServlet?action=list">📋 View All Shipments</a>
        <a href="index.jsp">← Home</a>
    </div>
</div>

</body>
</html>
