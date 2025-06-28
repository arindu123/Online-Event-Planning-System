<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <title>ZennEvent</title>
  <style>
  		:root {
            --main-color: #4a76b5;
            --light-color-1: #f0f6ff;
            --light-color-2: #c0d5f5;
            --accent-color: #6d92cb;
            --dark-color: #2d4a73;
            --text-color: #333;
            --transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
        }
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    /* Header Styles */
    header {
        background-color: rgba(255, 255, 255, 0.98);
        box-shadow: 0 2px 15px rgba(0, 0, 0, 0.05);
        position: sticky;
        top: 0;
        z-index: 100;
        backdrop-filter: blur(5px);
    }
    
    .header-container {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 20px;
        max-width: 1200px;
        margin: 0 auto;
    }
    
    .logo {
        display: flex;
        align-items: center;
    }
    
    .logo-text {
        font-size: 1.8rem;
        font-weight: 700;
        color: var(--main-color);
        text-decoration: none;
        transition: var(--transition);
    }
    
    .logo-text:hover {
        transform: scale(1.05);
    }
    
    .logo-text span {
        color: var(--dark-color);
    }

    .logo-img {
        width: 50px;
        height: 50px;
        margin-right: 10px;
    }
    
    nav ul {
        display: flex;
        list-style: none;
    }
    
    nav ul li {
        margin-left: 25px;
    }
    
    nav ul li a {
        text-decoration: none;
        color: var(--text-color);
        font-weight: 500;
        font-size: 1rem;
        transition: var(--transition);
        position: relative;
        padding: 5px 0;
    }
    
    nav ul li a:hover {
        color: var(--main-color);
    }
    
    nav ul li a::after {
        content: '';
        position: absolute;
        width: 0;
        height: 2px;
        background-color: var(--main-color);
        left: 0;
        bottom: 0;
        transition: var(--transition);
    }
    
    nav ul li a:hover::after {
        width: 100%;
    }
    
 
    
    .header-btn {
        background-color: var(--main-color);
        color: white;
        padding: 10px 24px;
        border-radius: 50px;
        text-decoration: none;
        font-weight: 600;
        transition: var(--transition);
        box-shadow: 0 4px 12px rgba(74, 118, 181, 0.25);
        border: 2px solid transparent;
    }
    
    .header-btn:hover {
        background-color: transparent;
        color: var(--main-color);
        border-color: var(--main-color);
        transform: translateY(-2px);
    }
	
	 .profile{
        width:65px;
        height:65px;
        margin-left:5px;
        }
    /* User section styling */
    .user-section {
        display: flex;
        align-items: center;
    }
    
    .user-greeting {
        margin-right: 15px;
        font-weight: 500;
        color: var(--dark-color);
    }
    
    
    /* Mobile responsiveness enhancements */
    @media (max-width: 768px) {
        nav ul {
            display: none;
            flex-direction: column;
            position: absolute;
            top: 80px;
            left: 0;
            width: 100%;
            background-color: white;
            padding: 20px;
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.1);
        }
        
        nav ul.active {
            display: flex;
        }
        
        nav ul li {
            margin: 10px 0;
        }
        
        .mobile-menu-btn {
            display: block;
        }
        
        .mobile-only {
            display: block;
        }
        
        .user-section .header-btn {
            padding: 8px 16px;
            font-size: 0.9rem;
        }
        
        .user-greeting {
            display: none; /* Hide greeting on mobile to save space */
        }
       
    }
    
    @keyframes rotate {
        from { transform: rotate(0deg); }
        to { transform: rotate(360deg); }
    }
  </style>
</head>
<body>
    <%-- Header Section with Dynamic Login/Logout Button --%>
    <header>
        <div class="header-container">
            <div class="logo">
                <img class="logo-img" src="images/logo (3).png">
                <a href="Home.jsp" class="logo-text">Zen<span>Event</span></a>
            </div>
            <nav>
               
                <ul id="menu">
                    <li><a href="Home.jsp">Home</a></li>
                    <li><a href="CustViewServlet">Packages</a></li>
                    <li><a href="form.jsp">Booking</a></li>
                    <li><a href="AboutUs.jsp">About Us</a></li>
                    <li><a href="ContactUs.jsp">Contact Us</a></li>
                </ul>
            </nav>
            
            <%-- User section with greeting and login/logout button --%>
            <div class="user-section">
                <% if(session.getAttribute("userId") != null) { %>
                   <div class="user-greeting">
    				Welcome, <%= session.getAttribute("userName") %>!
				  </div>
                    <a href="UserLogOutServlet" class="header-btn">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                <% } else { %>
                    <a href="login.jsp" class="header-btn">
                        <i class="fas fa-sign-in-alt"></i> Login
                    </a>
                <% } %>
            </div>
            <a href="UserProfileServlet" ><img src="images/user.png" class= "profile"></a>
        </div>
    </header>

    <!-- Your page content goes here -->

    <script>
    document.addEventListener('DOMContentLoaded', function() {
        // Mobile menu toggle
        const menuBtn = document.querySelector('.mobile-menu-btn');
        const menuList = document.querySelector('#menu');
        
        if (menuBtn && menuList) {
            menuBtn.addEventListener('click', function() {
                menuList.classList.toggle('active');
                // Rotate icon when menu is active
                const icon = menuBtn.querySelector('i');
                if (icon) {
                    icon.classList.toggle('fa-bars');
                    icon.classList.toggle('fa-times');
                }
            });
        }
        
        
    });
    
    
    </script>
</body>
</html>