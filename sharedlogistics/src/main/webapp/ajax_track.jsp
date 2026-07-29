<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quick AJAX Search - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('tracking.jpg') center/cover no-repeat; padding:20px; color:white; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.6); }
.box { position:relative; z-index:2; width:580px; max-width:90%; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); padding:35px; border-radius:15px; box-shadow:0 8px 32px rgba(0,0,0,0.4); border:1px solid rgba(255,255,255,0.2); }
h2 { text-align:center; margin-bottom:20px; font-size:30px; }
.search-box { display:flex; gap:10px; margin-bottom:20px; }
.search-box input { flex:1; padding:12px; border:none; border-radius:8px; outline:none; font-size:15px; background:rgba(255,255,255,0.9); color:#333; }
.search-box button { padding:12px 24px; border:none; border-radius:8px; background:#9b59b6; color:white; font-size:15px; font-weight:bold; cursor:pointer; transition:0.3s; }
.search-box button:hover { background:#8e44ad; }
.result-card { display:none; background:rgba(0,0,0,0.35); padding:20px; border-radius:10px; border:1px solid #9b59b6; margin-top:15px; }
.result-card p { margin:10px 0; font-size:15px; }
.badge { display:inline-block; padding:4px 10px; border-radius:12px; background:#00ff88; color:#111; font-weight:bold; font-size:12px; }
.loader { display:none; text-align:center; color:#9b59b6; font-weight:bold; margin:15px 0; }
</style>
</head>
<body>

<div class="box">
    <h2>AJAX Package Search</h2>

    <div class="search-box">
        <input type="text" id="ajaxTrackingId" placeholder="Enter Registration ID" value="LOGI-1001">
        <button type="button" onclick="performAjaxSearch()">Quick Search</button>
    </div>

    <div class="loader" id="loader">⚡ Querying Java Servlet via AJAX...</div>

    <div class="result-card" id="resultCard">
        <p><strong>Tracking Number:</strong> <span id="resTracking"></span></p>
        <p><strong>Sender:</strong> <span id="resSender"></span></p>
        <p><strong>Receiver:</strong> <span id="resReceiver"></span></p>
        <p><strong>Destination:</strong> <span id="resDestination"></span></p>
        <p><strong>Status:</strong> <span class="badge" id="resStatus"></span></p>
        <p><strong>Estimated Delivery:</strong> <span id="resEst"></span></p>
    </div>

    <div style="text-align:center; margin-top:20px;">
        <a href="index.jsp" style="color:#ddd; text-decoration:none; font-size:14px;">← Back to Home</a>
    </div>
</div>

<script>
    function performAjaxSearch() {
        const trackingId = document.getElementById("ajaxTrackingId").value.trim();
        const loader = document.getElementById("loader");
        const resultCard = document.getElementById("resultCard");

        if (!trackingId) {
            alert("Please enter a valid Registration ID!");
            return;
        }

        loader.style.display = "block";
        resultCard.style.display = "none";

        fetch("QuickTrackAjaxServlet?trackingId=" + encodeURIComponent(trackingId))
            .then(response => response.json())
            .then(data => {
                loader.style.display = "none";
                if (data.found) {
                    document.getElementById("resTracking").textContent = data.trackingNumber;
                    document.getElementById("resSender").textContent = data.sender;
                    document.getElementById("resReceiver").textContent = data.receiver;
                    document.getElementById("resDestination").textContent = data.destination;
                    document.getElementById("resStatus").textContent = data.status;
                    document.getElementById("resEst").textContent = data.estimatedDelivery;
                    resultCard.style.display = "block";
                } else {
                    alert(data.message || "Package not found.");
                }
            })
            .catch(err => {
                loader.style.display = "none";
                alert("Error connecting to QuickTrackAjaxServlet: " + err.message);
            });
    }
</script>

</body>
</html>
