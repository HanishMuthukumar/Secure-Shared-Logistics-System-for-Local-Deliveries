<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.sharedlogistics.listener.ActiveSessionListener" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Active Users - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('loginpage.jpg') center/cover no-repeat; padding:20px; color:white; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.6); }
.box { position:relative; z-index:2; width:480px; padding:35px; border-radius:15px; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); box-shadow:0 8px 32px rgba(0,0,0,0.4); text-align:center; border:1px solid rgba(255,255,255,0.2); }
h2 { margin-bottom:15px; font-size:28px; }
.active-count { font-size:64px; font-weight:bold; color:#00ff88; margin:15px 0; text-shadow:0 2px 10px rgba(0,0,0,0.5); }
.btn { display:inline-block; margin-top:15px; padding:12px 24px; background:#f39c12; color:white; border-radius:8px; text-decoration:none; font-weight:bold; }
</style>
</head>
<body>

<div class="box">
    <h2>Active Online Sessions</h2>

    <%
        int activeCount = ActiveSessionListener.getActiveSessions();
        if (activeCount == 0 && application.getAttribute("activeUserCount") != null) {
            activeCount = (Integer) application.getAttribute("activeUserCount");
        }
        if (activeCount < 1) activeCount = 1;
    %>

    <div class="active-count"><%= activeCount %></div>
    <p>Currently Active User Sessions</p>

    <a href="active_users.jsp" class="btn">Refresh Active Status</a>
    <br><br>
    <a href="index.jsp" style="color:#ddd; text-decoration:none; font-size:14px;">← Back to Home</a>
</div>

</body>
</html>
