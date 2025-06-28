<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | Home</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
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
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: var(--light-color-1);
            color: var(--text-color);
            line-height: 1.6;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
        
        .btn {
            display: inline-block;
            background-color: white;
            color: var(--main-color);
            padding: 14px 32px;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            font-size: 1.1rem;
            transition: var(--transition);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            border: 2px solid transparent;
        }
        
        .btn:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        
        /* Slider */
        .slider-container {
            width: 100%;
            position: relative;
            overflow: hidden;
            height: 580px;
        }
        
        .slider {
            width: 100%;
            height: 100%;
        }
        
        .slide {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            opacity: 0;
            transition: opacity 0.8s ease;
            background-position: center;
            background-size: cover;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .slide.active {
            opacity: 1;
        }
        
        .slide-content {
            color: white;
            text-align: center;
            padding: 20px;
            max-width: 800px;
            z-index: 2;
        }
        
        .slide-content h2 {
            font-size: 3rem;
            margin-bottom: 1rem;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.5);
        }
        
        .slide-content p {
            font-size: 1.2rem;
            margin-bottom: 1.5rem;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
        }
        
        .slide::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.2); 
        }
        
        .slider-nav {
            position: absolute;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 10px;
            z-index: 10;
        }
        
        .slider-dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.5);
            cursor: pointer;
            transition: all 0.2s ease;
        }
        
        .slider-dot.active {
            background-color: white;
            transform: scale(1.2);
        }
        
        .slider-btn {
            position: absolute;
            top: 50%;
            transform: translateY(-50%);
            width: 50px;
            height: 50px;
            background-color: rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            font-size: 24px;
            color: white;
            border: none;
            z-index: 10;
            transition: all 0.3s ease;
        }
        
        .slider-btn:hover {
            background-color: rgba(255, 255, 255, 0.5);
        }
        
        .prev {
            left: 20px;
        }
        
        .next {
            right: 20px;
        }
        
        /* Features Section */
        .features {
            padding: 80px 0;
        }
        
        .section-header {
            text-align: center;
            margin-bottom: 20px;
        }
        
        .section-subtitle {
            display: inline-block;
            background-color: rgba(74, 118, 181, 0.1);
            color: var(--main-color);
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 15px;
        }
        
        .features-title {
            text-align: center;
            margin-bottom: 60px;
            color: var(--main-color);
            font-size: 2.5rem;
        }
        
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }
        
        .feature-card {
            background-color: white;
            border-radius: 24px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: 0 10px 20px rgba(74, 118, 181, 0.08);
            transition: var(--transition);
            border: 1px solid rgba(74, 118, 181, 0.05);
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(74, 118, 181, 0.15);
        }
        
        .feature-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 80px;
            height: 80px;
            margin: 0 auto 25px;
            font-size: 2.5rem;
            color: var(--main-color);
            background-color: rgba(74, 118, 181, 0.1);
            border-radius: 50%;
            transition: var(--transition);
        }
        
        .feature-card:hover .feature-icon {
            background-color: var(--main-color);
            color: white;
            transform: rotateY(180deg);
        }
        
        .feature-card h3 {
            font-size: 1.5rem;
            margin-bottom: 15px;
            color: var(--dark-color);
        }
        
        .feature-card p {
            color: #666;
            font-size: 1.1rem;
        }
        
        /* How It Works Section*/
    .how-it-works {
        padding: 80px 0;
        background-color: #f8fbff;
        text-align: center;
    }
    
    .section-subtitle {
        display: inline-block;
        background-color: rgba(74, 118, 181, 0.1);
        color: #4a76b5;
        padding: 5px 15px;
        border-radius: 20px;
        font-size: 0.9rem;
        font-weight: 600;
        margin-bottom: 15px;
        text-transform: uppercase;
    }
    
    .section-title {
        font-size: 2.5rem;
        color: #333;
        margin-bottom: 15px;
    }
    
    .section-description {
        max-width: 700px;
        margin: 0 auto 50px;
        color: #4a76b5;
        font-size: 1.1rem;
        font-weight:bold;
    }
    
    
    .steps-container::before {
    	content: '';
    	position: absolute;
		top: 40px; 
    	left: 20%;
    	right: 20%;
    	height: 2px;
    	background-color: #e1e8f0;
    	z-index: 1;
    }
    
    .step {
        flex: 1;
        min-width: 200px;
        display: flex;
        flex-direction: column;
        align-items: center;
        margin-bottom: 20px;
    }
    
    .step-number {
        width: 60px;
        height: 60px;
        background-color: #4a76b5;
        color: white;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        font-weight: bold;
        margin-bottom: 20px;
        box-shadow: 0 5px 15px rgba(74, 118, 181, 0.3);
    }
    .step-number:hover{
    	 transform: translateY(-5px);
    }
    .step-title {
        font-size: 1.3rem;
        margin-bottom: 10px;
        color: #333;
    }
    
    .step-description {
        color: ;
        font-size: 1rem;
        line-height: 1.5;
    }
    
    
    /* Responsive adjustments */
    @media (max-width: 768px) {
        .steps-container {
            flex-direction: column;
            align-items: center;
        }
        
        .step {
            max-width: 300px;
        }
    }
        
        /* CTA Section */
        .cta {
            background: linear-gradient(135deg, var(--light-color-2), #e8f0ff);
            padding: 80px 0;
            text-align: center;
            border-radius: 30px;
            margin: 0 20px 80px;
            box-shadow: 0 15px 30px rgba(74, 118, 181, 0.1);
            position: relative;
            overflow: hidden;
        }
        
        .cta::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url("data:image/svg+xml,%3Csvg width='80' height='80' viewBox='0 0 80 80' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='%234a76b5' fill-opacity='0.05' fill-rule='evenodd'%3E%3Cpath d='M0 0h40v40H0V0zm40 40h40v40H40V40zm0-40h2l-2 2V0zm0 4l4-4h2l-6 6V4zm0 4l8-8h2L40 10V8zm0 4L52 0h2L40 14v-2zm0 4L56 0h2L40 18v-2zm0 4L60 0h2L40 22v-2zm0 4L64 0h2L40 26v-2zm0 4L68 0h2L40 30v-2zm0 4L72 0h2L40 34v-2zm0 4L76 0h2L40 38v-2zm0 4L80 0v2L42 40h-2zm4 0L80 4v2L46 40h-2zm4 0L80 8v2L50 40h-2zm4 0l28-28v2L54 40h-2zm4 0l24-24v2L58 40h-2zm4 0l20-20v2L62 40h-2zm4 0l16-16v2L66 40h-2zm4 0l12-12v2L70 40h-2zm4 0l8-8v2l-6 6h-2zm4 0l4-4v2l-2 2h-2z' /%3E%3C/g%3E%3C/svg%3E") center/cover;
            opacity: 0.5;
        }
        
        .cta .container {
            position: relative;
            z-index: 2;
        }
        
        .cta h2 {
            font-size: 2.5rem;
            color: var(--main-color);
            margin-bottom: 20px;
        }
        
        .cta p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 0 auto 35px;
            color: #444;
        }
        
        .cta .btn {
            background: linear-gradient(135deg, var(--main-color), var(--dark-color));
            color: white;
            border: none;
        }
        
        .cta .btn:hover {
            background: linear-gradient(135deg, var(--dark-color), var(--main-color));
        }
        
 
    
            
    </style>
</head>
<body>
   <%@ include file="Header.jsp" %>  
    
    <!-- Full-width slider implementation -->
    <div class="slider-container">
        <div class="slider">
            <div class="slide active" style="background-image: url('images/corporate-events.jpg');">
                <div class="slide-content">
                    <h2>Corporate Events</h2>
                    <p>Plan seamless corporate gatherings that leave a lasting impression.</p>
                </div>
            </div>
            <div class="slide" style="background-image: url('images/wedding-event.webp');">
                <div class="slide-content">
                    <h2>Wedding Planning</h2>
                    <p>Make your special day perfect with our comprehensive wedding planning tools.</p>
                </div>
            </div>
            <div class="slide" style="background-image: url('images/birthday.webp');">
                <div class="slide-content">
                    <h2>Birthday Celebrations</h2>
                    <p>Create memorable birthday experiences with our event planning system.</p>
                </div>
            </div>
            <div class="slide" style="background-image: url('images/conference.jpg');">
                <div class="slide-content">
                    <h2>Conference Management</h2>
                    <p>Streamline your conference planning with our comprehensive tools.</p>
                </div>
            </div>
            <div class="slide" style="background-image: url('images/live.webp');">
                <div class="slide-content">
                    <h2>Live Entertainment</h2>
                    <p>Create unforgettable live entertainment experiences with our event platform.</p>
                </div>
            </div>
        </div>
        
        <button class="slider-btn prev">&#10094;</button>
        <button class="slider-btn next">&#10095;</button>
        
        <div class="slider-nav">
            <div class="slider-dot active"></div>
            <div class="slider-dot"></div>
            <div class="slider-dot"></div>
            <div class="slider-dot"></div>
            <div class="slider-dot"></div>
        </div>
    </div>
    
    <!-- Features Section -->
    <section class="features">
        <div class="container">
            <div class="section-header">
                <span class="section-subtitle">Our Features</span>
                <h2 class="features-title">Why Choose ZenEvent?</h2>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon"><i class="fas fa-tasks"></i></div>
                    <h3>Easy Planning</h3>
                    <p>Intuitive tools to create, manage, and track every aspect of your event planning process.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon"><i class="fas fa-users"></i></div>
                    <h3>Guest Management</h3>
                    <p>Effortlessly manage guest lists, send invitations, and track RSVPs in one place.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon"><i class="fas fa-map-marker-alt"></i></div>
                    <h3>Venue Selection</h3>
                    <p>Browse and compare venues with our comprehensive database of event locations.</p>
                </div>
            </div>
        </div>
    </section>
   <!-- How it works-->
   <section class="how-it-works">
    <div class="container">
        <div class="section-header">
            <span class="section-subtitle">SIMPLE PROCESS</span>
            <h2 class="section-title">How ZenEvent Works</h2>
            <p class="section-description">Follow these simple steps to create and manage your event</p>
        </div>
        
        <div class="steps-container">
            <div class="step">
                <div class="step-number">1</div>
                <h3 class="step-title">Create Account</h3>
                <p class="step-description">Sign up and set up your organization profile in minutes.</p>
            </div>
            
            
            <div class="step">
                <div class="step-number">2</div>
                <h3 class="step-title">View Our Packages</h3>
                <p class="step-description">Use our packages tools to see our created event packages.</p>
            </div>
            
            <div class="step">
                <div class="step-number">3</div>
                <h3 class="step-title">Book events</h3>
                <p class="step-description">If you are willing to book our package or you can customize an event.</p>
            </div>
            
            <div class="step">
                <div class="step-number">4</div>
                <h3 class="step-title">Payment Process</h3>
                <p class="step-description">If you want to book an event advance should be paid.</p>
            </div>
        </div>
    </div>
</section>
    
 <%-- CTA Section with Role-Based Display --%>
<section class="cta">
    <div class="container">
        <%-- Check if user is admin and display appropriate content --%>
        <% if (session.getAttribute("userRole") != null && session.getAttribute("userRole").equals("Admin")) { %>
            <%-- Admin CTA Content --%>
            <h2>Manage Your Event Calendar</h2>
            <p>Create and organize new events for your clients through our streamlined planning system.</p>
            <a href="AddEventPackages.jsp" class="btn">Add New Event</a>
        <% } else { %>
            <%-- Regular User CTA Content --%>
            <h2>Ready to Plan Your Next Event?</h2>
            <p>Join thousands of event planners who trust ZenEvent to create memorable experiences.</p>
            <a href="createAccount.jsp" class="btn">Sign Up Now</a>
        <% } %>
    </div>
</section>
    
    <%@ include file="Footer.jsp" %>
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Mobile menu toggle
            const menuBtn = document.querySelector('.mobile-menu-btn');
            const menuList = document.querySelector('#menu');
            
            if (menuBtn) {
                menuBtn.addEventListener('click', function() {
                    menuList.classList.toggle('active');
                    // Rotate icon when menu is active
                    const icon = menuBtn.querySelector('i');
                    icon.classList.toggle('fa-bars');
                    icon.classList.toggle('fa-times');
                });
            }
            
            // Slider functionality
            const slides = document.querySelectorAll('.slide');
            const dots = document.querySelectorAll('.slider-dot');
            const prevBtn = document.querySelector('.prev');
            const nextBtn = document.querySelector('.next');
            
            let currentSlide = 0;
            const maxSlide = slides.length - 1;
            
            // Function to update active slide
            function showSlide(n) {
                // Remove active class from all slides
                slides.forEach(slide => {
                    slide.classList.remove('active');
                });
                
                // Remove active class from all dots
                dots.forEach(dot => {
                    dot.classList.remove('active');
                });
                
                // Add active class to current slide and dot
                slides[n].classList.add('active');
                dots[n].classList.add('active');
                
                currentSlide = n;
            }
            
            // Next slide handler
            function nextSlide() {
                currentSlide = currentSlide === maxSlide ? 0 : currentSlide + 1;
                showSlide(currentSlide);
            }
            
            // Previous slide handler
            function prevSlide() {
                currentSlide = currentSlide === 0 ? maxSlide : currentSlide - 1;
                showSlide(currentSlide);
            }
            
            // Add event listeners
            nextBtn.addEventListener('click', nextSlide);
            prevBtn.addEventListener('click', prevSlide);
            
            // Add functionality to dots
            dots.forEach((dot, index) => {
                dot.addEventListener('click', () => {
                    showSlide(index);
                });
            });
            
            // Auto-play functionality
            let slideInterval = setInterval(nextSlide, 2150);
            
            // Pause autoplay on hover
            const sliderContainer = document.querySelector('.slider-container');
            sliderContainer.addEventListener('mouseenter', () => {
                clearInterval(slideInterval);
            });
            
            sliderContainer.addEventListener('mouseleave', () => {
                slideInterval = setInterval(nextSlide, 2150);
            });
            
            // Handle keyboard navigation
            document.addEventListener('keydown', (e) => {
                if (e.key === 'ArrowLeft') prevSlide();
                if (e.key === 'ArrowRight') nextSlide();
            });
            
            // Add animation to feature cards on scroll
            const featureCards = document.querySelectorAll('.feature-card');
            const observer = new IntersectionObserver(entries => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = 1;
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            });
            
            
            featureCards.forEach(card => {
                card.style.opacity = 0;
                card.style.transform = 'translateY(20px)';
                card.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                observer.observe(card);
            });
        });
    </script>
</body>
</html>