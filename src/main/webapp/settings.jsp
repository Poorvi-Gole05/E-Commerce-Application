<%@page import="com.mycompany.e_commerce.entities.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="components/common_css_js.jsp" %>

<%
User user = (User) session.getAttribute("current-user");
if (user == null) { response.sendRedirect("login.jsp"); return; }
%>

<!DOCTYPE html>
<html>
<head>
<title>Settings | MyCart</title>

<style>
body {
    margin: 0;
    font-family: "Inter", sans-serif;
    background: linear-gradient(135deg, #eef1ff, #fdfbff);
    animation: fadePage 0.8s ease-in-out;
}

@keyframes fadePage {
    from { opacity: 0; }
    to { opacity: 1; }
}

.main {
    margin-left: 230px;
    padding: 60px 50px;
}

/* HEADING WITH PULSATING NEON GLOW AND DOWNWARD SHIFT */
h2 {
    font-size: 38px;
    font-weight: 900;
    text-align: center;
    background: linear-gradient(135deg, #6c5ce7, #8f7cf0);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    text-shadow: 
        0 2px 8px rgba(108,92,231,0.5),
        0 0 15px rgba(108,92,231,0.35),
        0 0 25px rgba(108,92,231,0.2);
    margin-bottom: 45px;
    letter-spacing: 1px;
    animation: neonPulse 2.5s ease-in-out infinite;
    margin-top: 25px; /* slightly lower */
}

@keyframes neonPulse {
    0%, 100% {
        text-shadow: 
            0 2px 8px rgba(108,92,231,0.5),
            0 0 15px rgba(108,92,231,0.35),
            0 0 25px rgba(108,92,231,0.2),
            0 0 35px rgba(108,92,231,0.1);
    }
    50% {
        text-shadow: 
            0 2px 12px rgba(108,92,231,0.8),
            0 0 25px rgba(108,92,231,0.6),
            0 0 40px rgba(108,92,231,0.4),
            0 0 60px rgba(108,92,231,0.25);
    }
}

/* Profile Header */
.profile-header {
    display: flex;
    align-items: center;
    flex-direction: column;
    background: rgba(255,255,255,0.75);
    padding: 45px;
    border-radius: 20px;
    max-width: 760px;
    margin: auto;
    margin-bottom: 40px;
    backdrop-filter: blur(10px);
    box-shadow: 0 15px 40px rgba(0,0,0,0.08);
    animation: slideUp 0.6s ease-out;
    position: relative;
}

@keyframes slideUp {
    from { transform: translateY(25px); opacity: 0; }
    to { transform: translateY(0); opacity: 1; }
}

/* MAIN PROFILE ICON */
.matte-metal-icon {
    position: relative;
    height: 120px;
    width: 120px;
    border-radius: 50%;
    background: radial-gradient(circle at 35% 35%,
                #dfe2e8 0%,
                #caced8 25%,
                #b5bac7 50%,
                #a2a7b5 65%,
                #7f8390 85%,
                #6b6f7a 100%);
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 18px;
    box-shadow:
        inset 0 0 10px rgba(255,255,255,0.25),
        inset 0 0 7px rgba(0,0,0,0.25),
        0 8px 22px rgba(0,0,0,0.18),
        0 4px 12px rgba(0,0,0,0.12);
    border: 1px solid rgba(255,255,255,0.4);
    animation: metalFloat 4s ease-in-out infinite;
    cursor: pointer;
    transition: .32s ease;
    z-index: 1;
}

/* Floating animation */
@keyframes metalFloat {
    0% { transform: translateY(0); }
    50% { transform: translateY(-7px); }
    100% { transform: translateY(0); }
}

/* Tesla-style rotating lines on icon */
.matte-metal-icon::before,
.matte-metal-icon::after {
    content: "";
    position: absolute;
    border-radius: 50%;
    top: -6px;
    left: -6px;
    right: -6px;
    bottom: -6px;
    background: linear-gradient(90deg, rgba(108,92,231,0.6), rgba(108,92,231,0.2), rgba(108,92,231,0.6));
    z-index: -1;
    opacity: 0;
    transition: opacity 0.3s ease;
    pointer-events: none;
}

.matte-metal-icon::before { filter: blur(12px); }
.matte-metal-icon::after { filter: blur(6px); animation: rotateIcon 3s linear infinite; }

@keyframes rotateIcon {
    0% { transform: rotate(0deg); opacity: 1; }
    50% { transform: rotate(180deg); opacity: 0.6; }
    100% { transform: rotate(360deg); opacity: 1; }
}

.matte-metal-icon:hover::before,
.matte-metal-icon:hover::after { opacity: 1; }

.matte-metal-icon:hover {
    transform: scale(1.08);
    filter: brightness(1.12);
    box-shadow:
        inset 0 0 12px rgba(255,255,255,0.4),
        inset 0 0 10px rgba(0,0,0,0.3),
        0 14px 28px rgba(0,0,0,0.25),
        0 6px 16px rgba(0,0,0,0.18);
}

.profile-header h3 {
    margin-top: 20px;
    font-size: 23px;
    font-weight: 700;
    color: #222;
}

.profile-header p {
    margin-top: 5px;
    font-size: 15px;
    color: #666;
}

/* SETTINGS CARD */
.settings-card {
    background: rgba(255, 255, 255, 0.65);
    backdrop-filter: blur(12px);
    padding: 40px;
    border-radius: 25px;
    max-width: 760px;
    margin: auto;
    border: 1px solid rgba(255,255,255,0.5);
    box-shadow: 0 20px 50px rgba(0,0,0,0.1);
    transition: 0.35s ease;
    animation: fadeInForm 0.7s ease;
}

@keyframes fadeInForm {
    from { opacity: 0; transform: translateY(15px); }
    to { opacity: 1; transform: translateY(0); }
}

.settings-card:hover {
    transform: translateY(-6px) scale(1.02);
    box-shadow: 0 25px 65px rgba(108,92,231,0.25);
    border: 1px solid rgba(108,92,231,0.25);
}

/* Tesla-style inputs */
.form-group {
    margin-bottom: 25px;
    padding: 8px;
    border-radius: 12px;
    position: relative;
}

/* LABELS WITH GRADIENT & GLOW */
label {
    font-weight: 700;
    margin-bottom: 8px;
    display: block;
    font-size: 16px;
    background: linear-gradient(90deg, #6c5ce7, #8f7cf0);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    transition: 0.3s ease, text-shadow 0.3s ease;
}

.form-group:hover label {
    text-shadow: 0 0 8px rgba(108,92,231,0.5), 0 0 12px rgba(108,92,231,0.3);
}

.form-group:hover,
.form-group input:focus { transform: scale(1.02); }

/* Standard input */
input {
    position: relative;
    width: 100%;
    padding: 15px 17px;
    border-radius: 12px;
    border: 1.5px solid #d0d4dc;
    font-size: 15px;
    background: #fafbff;
    transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
    z-index: 1;
}

/* Rotating Tesla lines on input */
input::before,
input::after {
    content: "";
    position: absolute;
    border-radius: 12px;
    top: -3px;
    left: -3px;
    right: -3px;
    bottom: -3px;
    background: linear-gradient(90deg, rgba(108,92,231,0.6), rgba(108,92,231,0.2), rgba(108,92,231,0.6));
    z-index: -1;
    opacity: 0;
    transition: opacity 0.3s ease;
    pointer-events: none;
}

input::before { filter: blur(8px); }
input::after { filter: blur(4px); animation: rotateLine 2.5s linear infinite; }

@keyframes rotateLine {
    0% { transform: rotate(0deg) translateZ(0); opacity: 1; }
    50% { transform: rotate(180deg) translateZ(0); opacity: 0.6; }
    100% { transform: rotate(360deg) translateZ(0); opacity: 1; }
}

input:focus,
input:hover {
    transform: rotateX(2deg) rotateY(1deg) scale(1.03);
    border-color: #8f7cf0;
    box-shadow: 0 8px 20px rgba(108,92,231,0.35), inset 0 0 6px rgba(255,255,255,0.3);
    outline: none;
    background: #ffffff;
}

input:focus::before,
input:hover::before,
input:focus::after,
input:hover::after { opacity: 1; }

/* Save button */
.save-btn {
    width: 100%;
    padding: 15px;
    border-radius: 14px;
    background: linear-gradient(135deg, #6c5ce7, #8f7cf0);
    color: white;
    border: none;
    font-weight: 700;
    font-size: 17px;
    cursor: pointer;
    box-shadow: 0 12px 30px rgba(108,92,231,0.35);
    transition: 0.3s;
}

.save-btn:hover {
    transform: translateY(-3px);
    background: linear-gradient(135deg, #5a4cd0, #7b6ae4);
    box-shadow: 0 18px 40px rgba(108,92,231,0.5);
}

#snackbar {
    visibility: hidden;
    min-width: 300px;
    background: linear-gradient(135deg,#6c5ce7,#8f7cf0);
    color: white;
    text-align: center;
    border-radius: 10px;
    padding: 16px;
    position: fixed;
    left: 60%;
    bottom: 30px;
    transform: translateX(-50%);
    z-index: 9999;
    font-weight: 600;
    font-size: 16px;
    box-shadow: 0 10px 25px rgba(108,92,231,0.4);
    animation: fadeInUp 0.5s ease;
}

@keyframes fadeInUp {
    from { transform: translate(-50%, 20px); opacity: 0; }
    to { transform: translate(-50%, 0); opacity: 1; }
}

#snackbar.show {
    visibility: visible;
}
</style>

<%
    String message = (String) session.getAttribute("message");
%>

<div id="snackbar"><%= message %></div>
<script>
function showSnackbar() {
    let x = document.getElementById("snackbar");
    x.className = "show";

    setTimeout(() => {
        x.className = x.className.replace("show", "");
    }, 2000);
}
</script>
<%
    if (session.getAttribute("message") != null) {
%>
<script> showSnackbar(); </script>
<%
        session.removeAttribute("message");
    }
%>

</style>
</head>

<body>

<%@include file="components/sidebar.jsp" %>
<%@include file="components/topbar.jsp" %>

<div class="main">

    <h2>Account Settings</h2>
    
    <div class="profile-header">

        <!-- ULTRA-MODERN MATTE-METAL ICON WITH TESLA LINES -->
        <div class="matte-metal-icon">
            <svg viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                <circle cx="12" cy="7" r="4" />
                <path d="M5.5 21a6.5 6.5 0 0 1 13 0" />
            </svg>
        </div>

        <h3><%= user.getUserName() %></h3>
        <p><%= user.getUserEmail() %></p>

    </div>

    <!-- Settings Form -->
    <div class="settings-card">
        <form action="UpdateProfileServlet" method="post">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" value="<%= user.getUserName() %>">
            </div>

            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" value="<%= user.getUserEmail() %>">
            </div>

            <div class="form-group">
                <label>Change Password</label>
                <input type="password" name="password" placeholder="Enter new password">
            </div>

            <button class="save-btn" type="submit">Save Changes</button>

        </form>
    </div>

</div>

</body>
</html>
