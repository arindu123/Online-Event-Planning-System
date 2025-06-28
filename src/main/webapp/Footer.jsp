<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <title></title>
  <style>
    /* Global Variables */
    :root {
        --main-color: #4a76b5;
        --light-color-1: #f0f6ff;
        --light-color-2: #c0d5f5;
        --accent-color: #6d92cb;
        --dark-color: #2d4a73;
        --text-color: #333;
        --transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
    }

    /* Reset and Base Styles */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
     
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    /* Demo page content */
    .content {
      flex: 1;
      padding: 40px;
      text-align: center;
    }

    h1 {
      margin-bottom: 20px;
      color: var(--main-color);
    }

    p {
      margin-bottom: 20px;
      max-width: 800px;
      margin-left: auto;
      margin-right: auto;
    }

    /* Footer Styles */
    footer {
        background-color: var(--dark-color);
        color: white;
        padding: 80px 0 30px;
        position: relative;
        margin-top: auto; /* This pushes the footer to the bottom */
    }
    
    footer::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 15px;
        background: linear-gradient(90deg, var(--main-color), var(--accent-color), var(--main-color));
    }
    
    .footer-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 40px;
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
    }
    
    .footer-col h3 {
        font-size: 1.3rem;
        margin-bottom: 25px;
        position: relative;
        padding-bottom: 15px;
        color: #fff;
    }
    
    .footer-col h3::after {
        content: '';
        position: absolute;
        left: 0;
        bottom: 0;
        width: 40px;
        height: 3px;
        background: linear-gradient(90deg, var(--main-color), var(--accent-color));
        border-radius: 2px;
    }
    
    .footer-col ul {
        list-style: none;
    }
    
    .footer-col ul li {
        margin-bottom: 12px;
    }
    
    .footer-col ul li a {
        color: #ddd;
        text-decoration: none;
        transition: var(--transition);
        display: inline-block;
    }
    
    .footer-col ul li a:hover {
        color: white;
        transform: translateX(5px);
    }
    
    .footer-col p {
        margin-bottom: 25px;
        color: #ddd;
        line-height: 1.8;
        text-align: left;
    }
    
    .social-links {
        display: flex;
        gap: 15px;
        margin-top: 25px;
    }
    
    .social-links a {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 40px;
        height: 40px;
        background-color: rgba(255, 255, 255, 0.1);
        border-radius: 50%;
        color: white;
        text-decoration: none;
        transition: var(--transition);
        font-size: 1.2rem;
    }
    
    .social-links a:hover {
        background-color: var(--accent-color);
        transform: translateY(-5px);
    }
    
    .footer-bottom {
        text-align: center;
        margin-top: 60px;
        padding-top: 30px;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
        color: #aaa;
        font-size: 0.9rem;
    }
    
    .footer-bottom a {
        color: #ddd;
        text-decoration: none;
        transition: var(--transition);
    }
    
    .footer-bottom a:hover {
        color: white;
    }

    /* Back to top button */
    .back-to-top {
        position: fixed;
        bottom: 30px;
        right: 30px;
        width: 50px;
        height: 50px;
        background-color: var(--main-color);
        color: white;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        text-decoration: none;
        font-size: 1.2rem;
        opacity: 0;
        visibility: hidden;
        transition: var(--transition);
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        z-index: 1000;
    }

    .back-to-top.visible {
        opacity: 1;
        visibility: visible;
    }

    .back-to-top:hover {
        background-color: var(--accent-color);
        transform: translateY(-5px);
    }

    /* Rating button styles */
    .rating-button {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 12px 22px;
        background: linear-gradient(135deg, var(--main-color), var(--accent-color));
        color: white;
        border-radius: 50px;
        text-decoration: none;
        transition: var(--transition);
        font-weight: 600;
        box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        border: none;
        cursor: pointer;
        gap: 8px;
        margin-top: 20px;
    }
    
    .rating-button:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 20px rgba(0,0,0,0.25);
    }
    
    .rating-button i {
        font-size: 1rem;
    }
    
    .rating-section {
        text-align: center;
        margin-top: 40px;
        padding-top: 30px;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
    }
    
    .rating-section p {
        color: #ddd;
        margin-bottom: 15px;
        text-align: center;
    }
  </style>
</head>
<body>
 
  <!-- Back to top button -->
  <a href="#" class="back-to-top">
    <i class="fas fa-arrow-up"></i>
  </a>

  <!-- Footer -->
  <footer>
      <div class="footer-container">
          <div class="footer-col">
              <h3>ZenEvent</h3>
              <p>We make event planning stress-free and enjoyable. Our platform provides all the tools you need to create unforgettable experiences.</p>
              <div class="social-links">
                  <a href="#"><i class="fab fa-facebook-f"></i></a>
                  <a href="#"><i class="fab fa-linkedin-in"></i></a>
                  <a href="#"><i class="fab fa-instagram"></i></a>
              </div>
          </div>
          <div class="footer-col">
              <h3>Company</h3>
              <ul>
                  <li><a href="AboutUs.jsp"><i class="fas fa-angle-right"></i> About Us</a></li>
                  <li><a href="#"><i class="fas fa-angle-right"></i> Our Team</a></li>
                  
              </ul>
          </div>
          <div class="footer-col">
              <h3>Services</h3>
              <ul>
                  <li><a href="#"><i class="fas fa-angle-right"></i> Corporate Events</a></li>
                  <li><a href="#"><i class="fas fa-angle-right"></i> Weddings</a></li>
                  <li><a href="#"><i class="fas fa-angle-right"></i> Birthdays</a></li>
                  <li><a href="#"><i class="fas fa-angle-right"></i> Conferences</a></li>
              </ul>
          </div>
          <div class="footer-col">
              <h3>Contact Us</h3>
              <ul>
                  <li><a href="mailto:info@zenevent.com"><i class="fas fa-envelope"></i> info@zenevent.com</a></li>
                  <li><a href="tel:+94 71 81 81 889"><i class="fas fa-phone"></i> +94 71 81 81 889</a></li>
                  <li><a href="#"><i class="fas fa-map-marker-alt"></i> 123 Event Plaza, Colombo 7,   Sri Lanka</a></li>
                  
              </ul>
          </div>
      </div>
      
      <!-- Rating Section -->
      <div class="rating-section">
          <p>We value your feedback!</p>
          <a href="ListRatingServlet" class="rating-button">
              <i class="fas fa-star"></i> Rate Our Service
          </a>
      </div>
      
      <div class="footer-bottom">
          <p>&copy; <span class="current-year">2025</span> ZenEvent. All rights reserved. | <a href="#">Privacy Policy</a> | <a href="#">Terms of Service</a></p>
      </div>
  </footer>
  
  <script>
  document.addEventListener('DOMContentLoaded', function() {
      // Footer year update
      const yearElement = document.querySelector('.current-year');
      if (yearElement) {
          yearElement.textContent = new Date().getFullYear();
      }
      
      // Back to top functionality
      const backToTopBtn = document.querySelector('.back-to-top');
      if (backToTopBtn) {
          // Show button when user scrolls down
          window.addEventListener('scroll', function() {
              if (window.pageYOffset > 300) {
                  backToTopBtn.classList.add('visible');
              } else {
                  backToTopBtn.classList.remove('visible');
              }
          });
          
          // Scroll to top when clicked
          backToTopBtn.addEventListener('click', function(e) {
              e.preventDefault();
              window.scrollTo({
                  top: 0,
                  behavior: 'smooth'
              });
          });
      }
  });
  </script>
</body>
</html>