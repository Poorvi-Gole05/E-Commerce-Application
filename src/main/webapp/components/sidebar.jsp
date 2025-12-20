<div class="sidebar">
    <div class="logo">
        <i class="fa fa-shopping-bag"></i> MyCart
    </div>
    <ul>
        <li><a href="normal.jsp" class="active"><i class="fa fa-home"></i> Dashboard</a></li>
<!--        <li><a href="orders.jsp"><i class="fa fa-box"></i> Orders</a></li>
        <li><a href="wishlist.jsp"><i class="fa fa-heart"></i> Wishlist</a></li>-->
        <li><a href="settings.jsp"><i class="fa fa-cog"></i> Settings</a></li>
        <li><a href="LogoutServlet"><i class="fa fa-sign-out-alt"></i> Logout</a></li>
    </ul>
</div>

<style>
.sidebar {
    position: fixed;
    top: 0;
    left: 0;
    width: 230px;
    height: 100vh;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(10px);
    border-right: 1px solid rgba(255,255,255,0.1);
    color: #000;
    padding: 20px 0;
    box-shadow: 5px 0 15px rgba(0,0,0,0.1);
    transition: background 0.3s, color 0.3s;
}
.logo {
    font-size: 1.4rem;
    font-weight: 600;
    text-align: center;
    margin-bottom: 30px;
    color: black;
}
.sidebar ul {
    list-style: none;
    padding: 0;
}
.sidebar ul li {
    margin: 15px 0;
}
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

/* Dark mode styles */
body.dark-mode .sidebar {
    background: rgba(20,20,30,0.9);
    color: #eee;
}
body.dark-mode .sidebar .logo {
    color: #b388ff;
}
body.dark-mode .sidebar ul li a {
    color: #eee;
}
body.dark-mode .sidebar ul li a:hover, body.dark-mode .sidebar ul li a.active {
    background: linear-gradient(135deg, #b388ff, #7e57c2);
    color: #fff;
}
</style>
