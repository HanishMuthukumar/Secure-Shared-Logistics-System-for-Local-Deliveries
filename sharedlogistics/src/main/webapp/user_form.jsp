<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Profile - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('loginpage.jpg') center/cover no-repeat; padding:20px; color:white; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.6); }
.box { position:relative; z-index:2; width:480px; padding:35px; border-radius:15px; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); box-shadow:0 8px 32px rgba(0,0,0,0.4); border:1px solid rgba(255,255,255,0.2); }
h2 { text-align:center; margin-bottom:20px; font-size:28px; }
label { display:block; margin-top:12px; margin-bottom:6px; font-weight:500; }
input { width:100%; padding:12px; border:none; border-radius:8px; outline:none; font-size:15px; background:rgba(255,255,255,0.9); color:#333; }
button { width:100%; margin-top:22px; padding:14px; border:none; border-radius:8px; background:#f39c12; color:white; font-size:16px; font-weight:bold; cursor:pointer; transition:0.3s; }
button:hover { background:#d68910; }
</style>
</head>
<body>

<div class="box">
    <h2>User Profile Form</h2>

    <form action="UserSessionServlet" method="post">
        <label for="name">Full Name:</label>
        <input type="text" id="name" name="name" placeholder="Enter Full Name" required>

        <label for="email">Email Address:</label>
        <input type="email" id="email" name="email" placeholder="Enter Email Address" required>

        <label for="phone">Phone Number:</label>
        <input type="text" id="phone" name="phone" placeholder="Enter Phone Number" required>

        <button type="submit">Save Session Profile</button>
    </form>

    <div style="text-align:center; margin-top:15px;">
        <a href="index.jsp" style="color:#ddd; text-decoration:none; font-size:14px;">← Back to Home</a>
    </div>
</div>

</body>
</html>
