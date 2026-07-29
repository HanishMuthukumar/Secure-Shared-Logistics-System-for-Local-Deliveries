<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Cookie Settings - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('loginpage.jpg') center/cover no-repeat; padding:20px; color:white; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.6); }
.box { position:relative; z-index:2; width:520px; padding:35px; border-radius:15px; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); box-shadow:0 8px 32px rgba(0,0,0,0.4); border:1px solid rgba(255,255,255,0.2); }
h2 { text-align:center; margin-bottom:20px; font-size:28px; }
.cookie-list { background:rgba(0,0,0,0.3); padding:15px; border-radius:10px; margin-bottom:20px; font-size:14px; }
.cookie-item { display:flex; justify-content:space-between; align-items:center; padding:8px 0; border-bottom:1px solid rgba(255,255,255,0.1); }
label { display:block; margin-top:12px; margin-bottom:6px; font-weight:500; }
input { width:100%; padding:12px; border:none; border-radius:8px; outline:none; font-size:15px; background:rgba(255,255,255,0.9); color:#333; }
button { width:100%; margin-top:15px; padding:12px; border:none; border-radius:8px; background:#e74c3c; color:white; font-size:15px; font-weight:bold; cursor:pointer; transition:0.3s; }
button:hover { background:#c0392b; }
.notice { background:#2ecc71; color:white; padding:10px; border-radius:6px; margin-bottom:15px; text-align:center; font-weight:bold; }
</style>
</head>
<body>

<div class="box">
    <h2>Cookie Settings Manager</h2>

    <%
        String deleted = request.getParameter("deleted");
        if (deleted != null && !deleted.trim().isEmpty()) {
    %>
        <div class="notice">✔ Cookie <strong><%= deleted %></strong> deleted successfully via Servlet!</div>
    <% } %>

    <div class="cookie-list">
        <strong>Active Cookies Present in Request:</strong>
        <%
            Cookie[] cookies = request.getCookies();
            if (cookies != null && cookies.length > 0) {
                for (Cookie c : cookies) {
        %>
            <div class="cookie-item">
                <span><strong><%= c.getName() %></strong> = <code><%= c.getValue() %></code></span>
                <form action="DeleteCookieServlet" method="post" style="display:inline;">
                    <input type="hidden" name="cookieName" value="<%= c.getName() %>">
                    <button type="submit" style="margin:0; padding:4px 10px; font-size:12px;">Delete</button>
                </form>
            </div>
        <%
                }
            } else {
        %>
            <p style="color:#bbb; margin-top:5px;">No active cookies found.</p>
        <% } %>
    </div>

    <form action="DeleteCookieServlet" method="post">
        <label for="customCookie">Delete Specific Cookie Name:</label>
        <input type="text" id="customCookie" name="cookieName" value="logiVisitCount" required>
        <button type="submit">Execute Delete Cookie</button>
    </form>

    <div style="text-align:center; margin-top:20px;">
        <a href="VisitCounterServlet" style="color:#f39c12; text-decoration:none; font-weight:bold;">Create / Refresh Visit Cookie ➔</a>
        <br><br>
        <a href="index.jsp" style="color:#ddd; text-decoration:none; font-size:14px;">← Back to Home</a>
    </div>
</div>

</body>
</html>
