<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Session Status - LogiShare</title>
<style>
* { margin:0; padding:0; box-sizing:border-box; font-family:'Segoe UI',sans-serif; }
body { min-height:100vh; display:flex; justify-content:center; align-items:center; background:url('loginpage.jpg') center/cover no-repeat; padding:20px; color:white; }
body::before { content:""; position:fixed; inset:0; background:rgba(0,0,0,0.6); }
.box { position:relative; z-index:2; width:520px; padding:35px; border-radius:15px; background:rgba(255,255,255,0.18); backdrop-filter:blur(12px); box-shadow:0 8px 32px rgba(0,0,0,0.4); text-align:center; border:1px solid rgba(255,255,255,0.2); }
h2 { margin-bottom:15px; font-size:28px; }
.timer-box { font-size:42px; font-weight:bold; font-family:monospace; color:#f39c12; background:rgba(0,0,0,0.4); padding:20px; border-radius:12px; border:2px solid #f39c12; margin:20px 0; }
.alert-box { display:none; background:#e74c3c; color:white; padding:15px; border-radius:8px; font-weight:bold; margin-top:15px; }
.btn { display:inline-block; margin-top:20px; padding:12px 24px; background:#f39c12; color:white; border-radius:8px; text-decoration:none; font-weight:bold; }
</style>
</head>
<body>

<div class="box">
    <h2>Session Inactivity Monitor</h2>
    <p>Session automatically expires after 2 minutes of inactivity.</p>

    <div class="timer-box" id="timer">02:00</div>

    <div class="alert-box" id="timeoutAlert">
        ⚠️ SESSION TIMED OUT! You have been inactive for 2 minutes. Please log in again.
    </div>

    <a href="SessionTimeoutServlet" class="btn" onclick="resetTimer()">Refresh Session</a>
    <br><br>
    <a href="index.jsp" style="color:#ddd; text-decoration:none; font-size:14px;">← Back to Home</a>
</div>

<script>
    let totalSeconds = 120;
    const timerElement = document.getElementById("timer");
    const alertElement = document.getElementById("timeoutAlert");

    function updateCountdown() {
        if (totalSeconds <= 0) {
            timerElement.textContent = "00:00";
            alertElement.style.display = "block";
            return;
        }
        let mins = Math.floor(totalSeconds / 60);
        let secs = totalSeconds % 60;
        timerElement.textContent = String(mins).padStart(2, '0') + ":" + String(secs).padStart(2, '0');
        totalSeconds--;
    }

    setInterval(updateCountdown, 1000);
</script>

</body>
</html>
