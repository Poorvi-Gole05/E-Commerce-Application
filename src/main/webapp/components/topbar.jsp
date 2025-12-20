<div class="topbar">
    <div class="welcome">
        <i class="fas fa-store crisp-icon"></i>
        Welcome, <%= ((com.mycompany.e_commerce.entities.User)session.getAttribute("current-user")).getUserName() %>
    </div>
    <div class="actions">
        <button id="themeToggle" class="dark-btn">
            <i id="themeIcon" class="fa fa-moon"></i>
        </button>
    </div>
</div>

<style>
/* TOPBAR */
.topbar {
    position: fixed;
    top: 0;
    left: 230px;
    right: 0;
    height: 60px;
    background: rgba(255,255,255,0.75);
    backdrop-filter: blur(10px);
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 30px;
    box-shadow: 0 2px 15px rgba(0,0,0,0.08);
    z-index: 999;
    transition: 0.3s;
}

body.dark-mode .topbar {
    background: rgba(20,20,35,0.8);
    color: #f8f9fc;
}

/* ================================
   WELCOME TEXT + ANIMATION
   ================================ */
.welcome {
    font-weight: 700;
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 1.9rem;

    background: linear-gradient(90deg, #ff7deb, #8b7dff, #46f5ff);
    background-size: 200% auto;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;

    animation: shimmer 6s linear infinite, floatUp 4s ease-in-out infinite;
    position: relative;
}

/* Smooth shimmer */
@keyframes shimmer {
    0% { background-position: 0% }
    100% { background-position: 200% }
}

/* Floating effect */
@keyframes floatUp {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-6px); }
}

/* Shimmer faster on hover */
.welcome:hover {
    animation: shimmerFast 3s linear infinite, floatUp 4s ease-in-out infinite;
}

@keyframes shimmerFast {
    0% { background-position: 0% }
    100% { background-position: 200% }
}

/* Shine sweep effect */
.welcome::after {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;
    height: 100%;
    width: 40%;
    background: linear-gradient(120deg,
        transparent,
        rgba(255,255,255,0.4),
        transparent);
    transition: 0.6s;
}

.welcome:hover::after {
    left: 130%;
}

/* ================================
   CRISP ICON (NO BLUR)
   ================================ */

.crisp-icon {
    font-size: 1.8rem;

    /* FIX: Restore real color so it?s visible */
    -webkit-text-fill-color: currentColor !important;
    color: #8b7dff !important;

    text-shadow: none !important;

    filter: drop-shadow(0 0 1px rgba(140,120,255,0.9))
            drop-shadow(0 0 2px rgba(140,120,255,0.6));
    
    display: inline-block;
    animation: iconPulseSharp 3s ease-in-out infinite;
    transition: 0.25s ease;
}


/* Sharp pulse animation */
@keyframes iconPulseSharp {
    0%, 100% {
        transform: scale(1);
        filter: drop-shadow(0 0 1px rgba(140,120,255,1))
                drop-shadow(0 0 2px rgba(140,120,255,0.5));
    }
    50% {
        transform: scale(1.1);
        filter: drop-shadow(0 0 3px rgba(160,140,255,1));
    }
}

/* Hover effect */
.welcome:hover .crisp-icon {
    transform: scale(1.18) rotate(4deg);
    color: #ff7deb;

    filter: drop-shadow(0 0 2px rgba(255,120,235,1))
            drop-shadow(0 0 6px rgba(255,120,235,0.7));
}

/* Dark mode */
body.dark-mode .crisp-icon {
    color: #b9b6ff;
    filter: drop-shadow(0 0 1px rgba(185,182,255,0.9))
            drop-shadow(0 0 2px rgba(185,182,255,0.5));
}
</style>
