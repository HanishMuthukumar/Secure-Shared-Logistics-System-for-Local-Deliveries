<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Book Delivery - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('loginpage.jpg') center/cover no-repeat; padding:20px; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.55); }
.booking-container { position:relative; z-index:2; width:500px; max-height:90vh; overflow-y:auto; padding:35px; border-radius:15px; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); box-shadow:0 8px 32px rgba(0,0,0,0.4); color:white; border:1px solid rgba(255,255,255,0.2); }
.booking-container h2 { text-align:center; margin-bottom:20px; font-size:30px; }
.booking-container label { display:block; margin-top:12px; margin-bottom:6px; font-weight:500; }
.booking-container input, .booking-container textarea, .booking-container select { width:100%; padding:12px; border:none; border-radius:8px; outline:none; font-size:15px; background:rgba(255,255,255,0.9); color:#333; }
.booking-container textarea { height:80px; resize:none; }
.booking-container button { width:100%; margin-top:22px; padding:14px; border:none; border-radius:8px; background:#f39c12; color:white; font-size:16px; font-weight:bold; cursor:pointer; transition:0.3s; }
.booking-container button:hover { background:#d68910; }
.nav-back { display:block; text-align:center; margin-top:15px; color:#ddd; text-decoration:none; font-size:14px; }
.nav-back:hover { color:#f39c12; }
</style>
</head>
<body>

<div class="booking-container">
    <h2>LogiShare Booking</h2>

    <form action="BookingServlet" method="post">
        <label for="senderName">Sender Name:</label>
        <input type="text" id="senderName" name="senderName" placeholder="Enter Sender Name" required>

        <label for="receiverName">Receiver Name:</label>
        <input type="text" id="receiverName" name="receiverName" placeholder="Enter Receiver Name" required>

        <label for="pickupAddress">Pickup Address:</label>
        <textarea id="pickupAddress" name="pickupAddress" placeholder="Enter Pickup Address" required></textarea>

        <label for="destination">Destination Address:</label>
        <textarea id="destination" name="destination" placeholder="Enter Destination Address" required></textarea>

        <label for="weight">Package Weight (kg):</label>
        <input type="number" step="0.1" id="weight" name="weight" value="1.5" required>

        <button type="submit">Submit Delivery Booking</button>
    </form>

    <a href="index.jsp" class="nav-back">← Back to Home</a>
</div>

</body>
</html>
