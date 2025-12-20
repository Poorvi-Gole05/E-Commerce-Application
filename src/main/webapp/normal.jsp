<%@page import="com.mycompany.e_commerce.entities.User"%>
<%@page import="java.util.*"%>
<%@include file="components/common_css_js.jsp" %>

<%
    User user = (User) session.getAttribute("current-user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // ? Dynamic values coming from home servlet or JSP
    Integer cartCount = (Integer) request.getAttribute("cartCount");
    Integer orderCount = (Integer) request.getAttribute("orderCount");
    Integer wishlistCount = (Integer) request.getAttribute("wishlistCount");

    // Fallback if null
    if (cartCount == null) cartCount = 0;
    if (orderCount == null) orderCount = 0;
    if (wishlistCount == null) wishlistCount = 0;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard | MyCart</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f3f0ff, #f9f7ff);
            margin: 0;
            transition: 0.3s;
        }
        body.dark-mode {
            background: #121212 !important;
            color: #f0f0f0 !important;
        }

        .main { margin-left: 230px; padding: 80px 30px; }

        /* Sidebar */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 230px;
            height: 100vh;
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-right: 1px solid rgba(255,255,255,0.1);
            padding: 20px 0;
            transition: 0.3s;
        }
        body.dark-mode .sidebar { background: rgba(20,20,30,0.9); }

        .sidebar ul { list-style: none; padding: 0; }
        .sidebar ul li { margin: 15px 0; }
        .sidebar ul li a {
            color: black;
            text-decoration: none;
            padding: 12px 20px;
            display: block;
            border-radius: 10px;
            transition: 0.3s;
        }
        .sidebar ul li a:hover, .sidebar ul li a.active {
            background: linear-gradient(135deg, #7e57c2, #b388ff);
            color: #fff;
        }

        /* Topbar */
        .topbar {
            position: fixed;
            top: 0;
            left: 230px;
            right: 0;
            height: 60px;
            background: rgba(255,255,255,0.7);
            backdrop-filter: blur(8px);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            transition: 0.3s;
        }
        body.dark-mode .topbar { background: rgba(30,30,47,0.8); }

        .dark-btn {
            background: none !important;
            border: none !important;
            cursor: pointer;
            font-size: 1.4rem;
            border-radius: 50%;
            transition: 0.2s ease;
        }
        .dark-btn:hover {
            transform: scale(1.15);
            color: #7e57c2;
        }
        body.dark-mode .dark-btn:hover { color: #b3b3ff; }

        /* Dashboard Cards */
        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }
        .glass-card {
            background: rgba(255,255,255,0.75);
            backdrop-filter: blur(8px);
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
            transition: 0.3s;
        }
        body.dark-mode .glass-card {
            background: rgba(40,40,60,0.8);
            color: #f0f0f0;
        }

        .glass-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 25px rgba(126, 87, 194, 0.18);
        }

        /* --------------------------------------
           ? RECENT ACTIVITY ? CARD SWIPE EFFECT
           -------------------------------------- */

        .activity-feed { margin-top: 20px; }

        .activity-card {
            display: flex;
            align-items: center;
            background: rgba(255,255,255,0.55);
            border-radius: 14px;
            padding: 16px 18px;
            margin: 12px 0;
            backdrop-filter: blur(10px);
            border-left: 5px solid #b388ff;

            animation: cardSwipe 0.7s ease forwards;
            opacity: 0;

            transition: 0.25s ease;
            position: relative;
            overflow: hidden;
        }

        @keyframes cardSwipe {
            0% { opacity: 0; transform: translateX(-35px) skewX(-6deg); }
            100% { opacity: 1; transform: translateX(0) skewX(0deg); }
        }

        .activity-card:hover {
            transform: translateX(4px);
            border-left-color: #d3b3ff;
            box-shadow: 0 8px 20px rgba(140,70,255,0.25);
        }

        .activity-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, rgba(179,136,255,0.25), rgba(255,255,255,0.05));
            transition: 0.4s ease;
        }
        .activity-card:hover::before {
            left: 0;
        }

        @keyframes iconPulse {
            0%, 100% { box-shadow: 0 0 6px rgba(126,87,194,0.4); }
            50% { box-shadow: 0 0 14px rgba(179,136,255,0.8); }
        }

        .activity-icon {
            width: 45px;
            height: 45px;
            border-radius: 12px;
            background: linear-gradient(135deg, #7e57c2, #b388ff);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            margin-right: 15px;
            font-size: 20px;
            animation: iconPulse 2.8s infinite ease-in-out;
        }

        /* TEXT Hover underline + animation */
        .activity-text {
            font-size: 1rem;
            font-weight: 500;
            position: relative;
            padding-bottom: 3px;
            transition: 0.3s;
        }

        .activity-text::after {
            content: "";
            position: absolute;
            bottom: 0;
            left: 0;
            height: 2px;
            width: 0%;
            background: linear-gradient(90deg, #7e57c2, #b388ff);
            transition: 0.35s ease;
        }

        .activity-card:hover .activity-text {
            color: #7e57c2;
            transform: translateX(4px);
        }
        .activity-card:hover .activity-text::after { width: 100%; }

        /* Dark Mode */
        body.dark-mode .activity-card {
            background: rgba(50,50,70,0.7);
            border-left-color: #8f8fff;
        }
        body.dark-mode .activity-icon {
            background: linear-gradient(135deg, #6f6fff, #b3b3ff);
        }
        body.dark-mode .activity-card:hover .activity-text {
            color: #b3b3ff;
        }
    </style>
</head>

<body>

    <%@include file="components/sidebar.jsp" %>
    <%@include file="components/topbar.jsp" %>

    <div class="main">
        <h2>Dashboard Overview</h2>

        <div class="card-grid my-4">

            <!-- ? DYNAMIC VALUES -->
            <div class="glass-card">
                <i class="fa fa-shopping-cart" style="font-size: 30px;"></i>
                <h3><%= cartCount %></h3>
                <p>Items in Cart</p>
            </div>

            <div class="glass-card">
                <i class="fa fa-box" style="font-size: 30px;"></i>
                <h3><%= orderCount %></h3>
                <p>Total Orders</p>
            </div>

            <div class="glass-card">
                <i class="fa fa-heart" style="font-size: 30px;"></i>
                <h3><%= wishlistCount %></h3>
                <p>Wishlist Items</p>
            </div>

        </div>

        <!-- ? Recent Activity Section (unchanged except animations) -->
        <div class="glass-card mt-4">
            <h4>Recent Activity</h4>

            <div class="activity-feed">

                <div class="activity-card">
                    <div class="activity-icon"><i class="fas fa-shopping-cart"></i></div>
                    <div class="activity-text">Added new items to cart</div>
                </div>

                <div class="activity-card">
                    <div class="activity-icon"><i class="fas fa-box"></i></div>
                    <div class="activity-text">Ordered "Wireless Earbuds"</div>
                </div>

                <div class="activity-card">
                    <div class="activity-icon"><i class="fas fa-heart"></i></div>
                    <div class="activity-text">Added "Smartwatch" to Wishlist</div>
                </div>

            </div>
        </div>

    </div>

<script src="js/theme.js"></script>
</body>
</html>
