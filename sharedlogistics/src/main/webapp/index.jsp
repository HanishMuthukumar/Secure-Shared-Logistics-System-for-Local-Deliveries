<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>LogiShare - Secure Shared Logistics System</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

html{
    scroll-behavior:smooth;
}

body{
    font-family:'Segoe UI',Arial,sans-serif;
    color:#333;
}

/* Navbar */
nav{
    background:rgba(44,62,80,0.95);
    padding:15px 0;
    position:fixed;
    width:100%;
    top:0;
    z-index:1000;
}

nav ul{
    list-style:none;
    display:flex;
    justify-content:center;
    gap:25px;
    align-items:center;
    flex-wrap:wrap;
}

nav ul li a{
    color:#ddd;
    text-decoration:none;
    font-size:15px;
    font-weight:500;
    transition:0.3s;
    padding:4px 8px;
}

nav ul li a:hover{
    color:#f39c12;
}

/* Hero */
.hero{
    background:url('landing_lorry.jpg') center/cover no-repeat;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    text-align:center;
    position:relative;
}

.hero::before{
    content:"";
    position:absolute;
    inset:0;
    background:rgba(0,0,0,0.5);
}

.hero-text{
    position:relative;
    color:white;
    z-index:2;
}

.hero-text h1{
    font-size:52px;
    margin-bottom:10px;
}

.hero-text p{
    font-size:22px;
}

/* Slider */
.slider-section{
    padding:70px 20px;
    text-align:center;
}

.slider-section h2{
    margin-bottom:30px;
    color:#2c3e50;
}

.slider{
    max-width:1000px;
    margin:auto;
}

.slide{
    display:none;
    height:450px;
    border-radius:12px;
    overflow:hidden;
    position:relative;
    background-size:cover;
    background-position:center;
}

.slide.active{
    display:flex;
    justify-content:center;
    align-items:center;
}

.slide::before{
    content:"";
    position:absolute;
    inset:0;
    background:rgba(0,0,0,0.5);
}

.slide-content{
    position:relative;
    z-index:2;
    color:white;
    text-align:center;
    padding:20px;
}

.slide-content h3{
    font-size:40px;
    margin-bottom:15px;
}

.slide-content p{
    font-size:18px;
}

/* Services */
.services{
    padding:70px 20px;
    background:#f9f9f9;
    text-align:center;
}

.services-grid{
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:30px;
    max-width:1000px;
    margin:auto;
}

.service-card{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

.icon{
    font-size:40px;
    margin-bottom:15px;
}

/* Tracking */
.tracking{
    padding:70px 20px;
    text-align:center;
}

.tracking-box{
    max-width:600px;
    margin:auto;
    display:flex;
    gap:10px;
}

.tracking-box input{
    flex:1;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
}

.tracking-box button{
    padding:12px 20px;
    border:none;
    border-radius:6px;
    background:#2c3e50;
    color:white;
    cursor:pointer;
}

.tracking-box button:hover{
    background:#f39c12;
}

/* System Features Section */
.features-section{
    padding:70px 20px;
    background:#fff;
    text-align:center;
}

.features-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit, minmax(220px, 1fr));
    gap:20px;
    max-width:1100px;
    margin:30px auto 0;
}

.feature-card{
    background:#f8f9fa;
    padding:25px 20px;
    border-radius:10px;
    border:1px solid #e9ecef;
    transition:0.3s;
    text-decoration:none;
    color:#2c3e50;
}

.feature-card:hover{
    transform:translateY(-5px);
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
    border-color:#f39c12;
}

.feature-card h3{
    font-size:18px;
    margin-bottom:10px;
    color:#2c3e50;
}

.feature-card p{
    font-size:13px;
    color:#666;
}

/* Contact */
.contact{
    padding:70px 20px;
    background:#f9f9f9;
    text-align:center;
}

.contact-form{
    max-width:500px;
    margin:auto;
    text-align:left;
}

.contact-form label{
    display:block;
    margin-bottom:5px;
}

.contact-form input,
.contact-form textarea{
    width:100%;
    padding:12px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:6px;
}

.contact-form textarea{
    height:120px;
    resize:none;
}

.contact-form button{
    width:100%;
    padding:12px;
    background:#2c3e50;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
}

.contact-form button:hover{
    background:#f39c12;
}

/* Footer */
footer{
    background:#2c3e50;
    color:#ccc;
    text-align:center;
    padding:20px;
}

@media(max-width:768px){
    nav ul{
        flex-wrap:wrap;
        gap:15px;
    }
    .hero-text h1{
        font-size:32px;
    }
    .services-grid{
        grid-template-columns:1fr;
    }
    .tracking-box{
        flex-direction:column;
    }
    .slide{
        height:300px;
    }
}
</style>
</head>

<body>

<nav>
<ul>
<li><a href="index.jsp">Home</a></li>
<li><a href="book_delivery.jsp">Book Delivery</a></li>
<li><a href="track_delivery.jsp">Track Package</a></li>
<li><a href="TrackShipmentServlet?action=list">All Shipments</a></li>
<li><a href="active_users.jsp">Active Users</a></li>
<li><a href="user_form.jsp">User Profile</a></li>
<li><a href="VisitCounterServlet">Visit Counter</a></li>
<li><a href="timeout_demo.jsp">Session Status</a></li>
<li><a href="cookie_manager.jsp">Cookie Settings</a></li>
<li><a href="ajax_track.jsp">Quick Search</a></li>
</ul>
</nav>

<section class="hero" id="home">
<div class="hero-text">
<h1>Fast Local Deliveries</h1>
<p>Secure Shared Logistics System</p>
</div>
</section>

<section class="slider-section">
<h2>Why Choose LogiShare?</h2>

<div class="slider">

<div class="slide active" style="background-image:url('fast_slider.jpg');">
<div class="slide-content">
<h3>🚚 Fast Delivery</h3>
<p>Quick and affordable package delivery through trusted local drivers.</p>
</div>
</div>

<div class="slide" style="background-image:url('storage_slider.jpg');">
<div class="slide-content">
<h3>🏪 Storage Hubs</h3>
<p>Secure pickup and drop-off locations for flexible package handling.</p>
</div>
</div>

<div class="slide" style="background-image:url('secure_slider.jpg');">
<div class="slide-content">
<h3>🔐 Secure Verification</h3>
<p>Unique verification codes ensure safe and reliable deliveries.</p>
</div>
</div>

<div class="slide" style="background-image:url('tracking_slider.jpg');">
<div class="slide-content">
<h3>📍 Real-Time Tracking</h3>
<p>Monitor package movement with live updates and notifications.</p>
</div>
</div>

</div>
</section>

<section class="services" id="services">
<h2>Our Services</h2>

<div class="services-grid">

<div class="service-card">
<div class="icon">🚚</div>
<h3>Local Delivery</h3>
<p>Fast and reliable package delivery within the city.</p>
</div>

<div class="service-card">
<div class="icon">🏪</div>
<h3>Storage Hubs</h3>
<p>Safe package storage and collection points.</p>
</div>

<div class="service-card">
<div class="icon">🔐</div>
<h3>Secure Verification</h3>
<p>Protected package handover using verification codes.</p>
</div>

</div>
</section>

<section class="features-section">
<h2>Logistics Management Console</h2>
<p>Access all portal services and logistics database features below.</p>

<div class="features-grid">
    <a href="book_delivery.jsp" class="feature-card">
        <h3>📦 Book Delivery</h3>
        <p>Schedule a new local shipment with full package details.</p>
    </a>
    <a href="track_delivery.jsp" class="feature-card">
        <h3>🔍 Track Shipment</h3>
        <p>Search real-time status of your parcel using Registration ID.</p>
    </a>
    <a href="TrackShipmentServlet?action=list" class="feature-card">
        <h3>📋 Shipment Directory</h3>
        <p>Browse all active and delivered package records in database.</p>
    </a>
    <a href="ajax_track.jsp" class="feature-card">
        <h3>⚡ Quick Track (AJAX)</h3>
        <p>Instant asynchronous status lookup without page refresh.</p>
    </a>
    <a href="user_form.jsp" class="feature-card">
        <h3>👤 User Profile</h3>
        <p>Manage contact info and save preferences to active session.</p>
    </a>
    <a href="active_users.jsp" class="feature-card">
        <h3>👥 Active Users</h3>
        <p>View currently connected active sessions on the network.</p>
    </a>
</div>
</section>

<section class="tracking" id="tracking">
<h2>Track Your Package</h2>
<p>Enter your Registration ID to check delivery status</p>

<div class="tracking-box">
<input type="text" id="trackingId" placeholder="Enter Registration ID">
<button onclick="goToTracking()">Track</button>
</div>
</section>

<section class="contact" id="contact">
<h2>Contact Us</h2>

<form class="contact-form">

<label>Name</label>
<input type="text" required>

<label>Email</label>
<input type="email" required>

<label>Message</label>
<textarea required></textarea>

<button type="submit">Send Message</button>

</form>
</section>

<footer>
<p>&copy; 2026 LogiShare | CIT Coimbatore</p>
</footer>

<script>
function goToTracking(){
    const trackingId = document.getElementById("trackingId").value.trim();
    if(trackingId === ""){
        alert("Please enter Registration ID");
        return;
    }
    window.location.href = "TrackShipmentServlet?trackingId=" + encodeURIComponent(trackingId);
}
</script>

<script src="slider.js"></script>

</body>
</html>
