<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Booking Confirmation - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('loginpage.jpg') center/cover no-repeat; padding:20px; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.55); }
.card { position:relative; z-index:2; width:500px; padding:35px; border-radius:15px; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); box-shadow:0 8px 32px rgba(0,0,0,0.4); color:white; border:1px solid rgba(255,255,255,0.2); }
.status-badge { display:inline-block; padding:8px 16px; border-radius:20px; background:#2ecc71; color:white; font-weight:bold; margin-bottom:15px; }
.status-badge.error { background:#e74c3c; }
h2 { margin-bottom:15px; font-size:26px; }
p { font-size:16px; margin:10px 0; line-height:1.5; }
.tracking-code { background:rgba(0,0,0,0.3); padding:12px; border-radius:8px; font-family:monospace; font-size:20px; color:#f39c12; letter-spacing:2px; text-align:center; margin:15px 0; border:1px dashed #f39c12; }
.btn { display:inline-block; margin-top:20px; padding:12px 24px; background:#f39c12; color:white; border-radius:8px; text-decoration:none; font-weight:bold; }
.btn:hover { background:#d68910; }
</style>
</head>
<body>

<div class="card">
    <%
        Boolean isSuccess = (Boolean) request.getAttribute("isSuccess");
        String trackingId = (String) request.getAttribute("trackingId");
        String senderName = (String) request.getAttribute("senderName");
        String receiverName = (String) request.getAttribute("receiverName");
        String destination = (String) request.getAttribute("destination");
        String errorMessage = (String) request.getAttribute("errorMessage");

        if (isSuccess != null && isSuccess) {
    %>
        <span class="status-badge">✔ Booking Saved to MySQL</span>
        <h2>Delivery Order Confirmed</h2>
        <p><strong>Tracking Number:</strong></p>
        <div class="tracking-code"><%= trackingId %></div>
        <p><strong>Sender:</strong> <%= senderName %></p>
        <p><strong>Receiver:</strong> <%= receiverName %></p>
        <p><strong>Destination:</strong> <%= destination %></p>
        <a href="TrackShipmentServlet?trackingId=<%= trackingId %>" class="btn">Track Package Now</a>
    <% } else { %>
        <span class="status-badge error">✖ Database Notice</span>
        <h2>Booking Stored (Demo Mode)</h2>
        <div class="tracking-code"><%= trackingId %></div>
        <p>Order processed with ID <strong><%= trackingId %></strong> for <%= senderName %> to <%= destination %>.</p>
        <% if (errorMessage != null) { %>
            <p style="color:#ff6b6b; font-size:13px;">MySQL Details: <%= errorMessage %></p>
        <% } %>
        <a href="index.jsp" class="btn">Return to Home</a>
    <% } %>
</div>

</body>
</html>
