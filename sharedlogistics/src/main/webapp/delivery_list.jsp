<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.sharedlogistics.model.Shipment" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Package Directory - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; background:url('tracking.jpg') center/cover no-repeat; padding:40px 20px; color:white; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.65); }
.container { position:relative; z-index:2; max-width:1000px; margin:auto; background:rgba(255,255,255,0.15); backdrop-filter:blur(12px); padding:35px; border-radius:15px; box-shadow:0 8px 32px rgba(0,0,0,0.4); border:1px solid rgba(255,255,255,0.2); }
h2 { text-align:center; margin-bottom:20px; font-size:32px; }
table { width:100%; border-collapse:collapse; margin-top:20px; font-size:15px; }
th, td { padding:14px; text-align:left; border-bottom:1px solid rgba(255,255,255,0.15); }
th { background:rgba(243,156,18,0.3); color:#f39c12; font-weight:bold; }
tr:hover { background:rgba(255,255,255,0.1); }
.status-pill { display:inline-block; padding:4px 10px; border-radius:12px; font-size:12px; font-weight:bold; background:#3498db; color:white; }
.status-pill.DELIVERED { background:#2ecc71; }
.status-pill.BOOKED { background:#e74c3c; }
.btn-top { display:inline-block; padding:10px 20px; background:#f39c12; color:white; border-radius:8px; text-decoration:none; font-weight:bold; margin-bottom:15px; }
.btn-top:hover { background:#d68910; }
</style>
</head>
<body>

<div class="container">
    <h2>All Registered Shipments</h2>

    <div style="display:flex; justify-content:space-between; align-items:center;">
        <a href="book_delivery.jsp" class="btn-top">+ Book New Delivery</a>
        <a href="index.jsp" style="color:#ddd; text-decoration:none; font-weight:bold;">← Return Home</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Registration ID</th>
                <th>Sender</th>
                <th>Receiver</th>
                <th>Destination</th>
                <th>Weight (kg)</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Shipment> list = (List<Shipment>) request.getAttribute("shipmentList");
                if (list != null && !list.isEmpty()) {
                    for (Shipment s : list) {
            %>
                <tr>
                    <td><%= s.getId() %></td>
                    <td><strong><a href="TrackShipmentServlet?trackingId=<%= s.getTrackingId() %>" style="color:#f39c12; text-decoration:none;"><%= s.getTrackingId() %></a></strong></td>
                    <td><%= s.getSenderName() %></td>
                    <td><%= s.getReceiverName() %></td>
                    <td><%= s.getDestination() %></td>
                    <td><%= s.getWeight() %></td>
                    <td><span class="status-pill <%= s.getStatus() %>"><%= s.getStatus() %></span></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="7" style="text-align:center; padding:30px; color:#ddd;">No shipment records found in database.</td>
                </tr>
            <% } %>
        </tbody>
    </table>
</div>

</body>
</html>
