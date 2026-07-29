<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Profile Confirmation - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('loginpage.jpg') center/cover no-repeat; padding:20px; color:white; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.6); }
.box { position:relative; z-index:2; width:480px; padding:35px; border-radius:15px; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); box-shadow:0 8px 32px rgba(0,0,0,0.4); border:1px solid rgba(255,255,255,0.2); }
h2 { text-align:center; margin-bottom:15px; font-size:28px; }
.info-card { background:rgba(0,0,0,0.3); padding:20px; border-radius:10px; border:1px solid rgba(255,255,255,0.15); margin:15px 0; }
.info-card p { margin:10px 0; font-size:16px; }
.btn { display:inline-block; margin-top:15px; padding:12px 24px; background:#f39c12; color:white; border-radius:8px; text-decoration:none; font-weight:bold; text-align:center; }
</style>
</head>
<body>

<div class="box">
    <h2>Profile Session Data</h2>

    <div class="info-card">
        <p><strong>Stored Name:</strong> <%= session.getAttribute("userName") != null ? session.getAttribute("userName") : "N/A" %></p>
        <p><strong>Stored Email:</strong> <%= session.getAttribute("userEmail") != null ? session.getAttribute("userEmail") : "N/A" %></p>
        <p><strong>Stored Phone:</strong> <%= session.getAttribute("userPhone") != null ? session.getAttribute("userPhone") : "N/A" %></p>
        <p><strong>Session ID:</strong> <code style="color:#f39c12;"><%= session.getId() %></code></p>
    </div>

    <div style="text-align:center;">
        <a href="user_form.jsp" class="btn">Edit Profile Data</a>
        <br><br>
        <a href="index.jsp" style="color:#ddd; text-decoration:none; font-size:14px;">← Back to Home</a>
    </div>
</div>

</body>
</html>
