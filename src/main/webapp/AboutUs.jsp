<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
     <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | About Us</title>
    <style>
        :root {
            --primary-color: #3a86ff;
            --secondary-color: #4a76b5;
            --accent-color: #ff006e;
            --light-bg: #f8f9fa;
            --dark-text: #333;
            --light-text: #f8f9fa;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }
        
        body {
            background-color: var(--light-bg);
            color: var(--dark-text);
            line-height: 1.6;
        }
        
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .hero {
            background: url('images/wedding.jpg') center/cover;
            height: 400px;
            display: flex;
            align-items: center;
            position: relative;
        }
        
        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
        }
        
        .hero-content {
            position: relative;
            z-index: 1;
            color: var(--light-text);
            max-width: 800px;
            margin: 0 auto;
            text-align: center;
        }
        
        .hero-content h1 {
            font-size: 48px;
            margin-bottom: 20px;
            color:white;
        }
        
        .hero-content p {
            font-size: 18px;
            margin-bottom: 30px;
        }
        
        .section {
            padding: 80px 0;
        }
        
        .section-header {
            text-align: center;
            margin-bottom: 60px;
        }
        
        .section-header h2 {
            font-size: 36px;
            color: var(--primary-color);
            margin-bottom: 20px;
            position: relative;
            display: inline-block;
        }
        
        .section-header h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: var(--accent-color);
        }
        
        .about-content {
            display: flex;
            align-items: center;
            gap: 50px;
            margin-bottom: 60px;
        }
        
        .about-image {
            flex: 1;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .about-image img {
            width: 100%;
            height: auto;
            display: block;
        }
        
        .about-text {
            flex: 1;
        }
        
        .about-text h3 {
            font-size: 28px;
            margin-bottom: 15px;
            color: var(--secondary-color);
        }
        
        .about-text p {
            margin-bottom: 15px;
            font-size: 16px;
             text-align:justify;
        }
        
        .vision-mission {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 30px;
            margin-top: 60px;
            text-align:justify;
        }
        
        .vision, .mission {
            background-color: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease;
        }
        
        .vision:hover, .mission:hover {
            transform: translateY(-10px);
        }
        
        .vision h3, .mission h3 {
            font-size: 24px;
            margin-bottom: 15px;
            color: var(--secondary-color);
        }
        
        .team {
            background-color: var(--light-bg);
        }
        
        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 30px;
        }
        
        .team-member {
            background-color: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            transition: transform 0.3s ease;
        }
        
        .team-member:hover {
            transform: translateY(-10px);
        }
        
        .member-image {
            height: 250px;
            overflow: hidden;
        }
        
        .member-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .member-info {
            padding: 20px;
            text-align: center;
        }
        
        .member-info h3 {
            font-size: 18px;
            margin-bottom: 5px;
        }
        
        .member-info p {
            color: var(--primary-color);
            margin-bottom: 10px;
        }
        
        .stats {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: var(--light-text);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 30px;
        }
        
        .stat-item {
            text-align: center;
        }
        
        .stat-item h3 {
            font-size: 48px;
            margin-bottom: 10px;
        }
        
        .testimonials {
            background-color: white;
        }
        
        .testimonial-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .testimonial {
            text-align: center;
            padding: 30px;
            border-radius: 10px;
            background-color: var(--light-bg);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }
        
        .testimonial p {
            font-style: italic;
            margin-bottom: 20px;
            font-size: 18px;
        }
        
        .testimonial-author {
            font-weight: 600;
            color: var(--secondary-color);
        }
        
        @media screen and (max-width: 768px) {
            .about-content {
                flex-direction: column;
            }
            
            .vision-mission {
                grid-template-columns: 1fr;
            }
            
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
</head>
<body>
    <!-- Header included via JSP -->
    <%@ include file="Header.jsp"%>

    <section class="hero">
        <div class="hero-content container">
            <h1>We Create Memorable Experiences</h1>
            <p>ZennEvent transforms your vision into flawlessly executed events that leave lasting impressions.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="section-header">
                <h2>WHO WE ARE</h2>
            </div>
            <div class="about-content">
                <div class="about-image">
                    <img src="images/team.jpg" alt="ZennEvent team planning an event">
                </div>
                <div class="about-text">
                    <h3>A Team of Passionate Event Architects</h3>
                    <p>ZennEvent is a premier event planning system conceptualized in 2023. What started as an innovative idea has evolved into a comprehensive solution for event professionals worldwide.</p>
                    <p>At ZennEvent, we believe in transforming ordinary gatherings into extraordinary experiences. Our system integrates cutting-edge technology with human creativity to streamline the entire event planning process, from initial concept to flawless execution.</p>
                    <p>With a deep understanding of the events industry, ZennEvent aspires to become the leading platform for event planners, focusing on efficiency, creativity, and client satisfaction.</p>
                </div>
            </div>

            <div class="vision-mission">
                <div class="vision">
                    <h3>Vision</h3>
                    <p>To revolutionize the event planning industry by providing a comprehensive platform that empowers event professionals to create unforgettable experiences with efficiency and creativity.</p>
                </div>
                <div class="mission">
                    <h3>Mission</h3>
                    <p>Our mission at ZennEvent is to simplify the complex art of event planning through innovative technology. We are committed to developing intuitive tools that enhance creativity, streamline workflows, and elevate the quality of events worldwide while prioritizing sustainability and client satisfaction.</p>
                </div>
            </div>
        </div>
    </section>

    <section class="section team">
        <div class="container">
            <div class="section-header">
                <h2>OUR LEADERSHIP TEAM</h2>
            </div>
            <div class="team-grid">
                <div class="team-member">
                    <div class="member-image">
                        <img src="images/sophia.png" alt="Sophia Chen">
                    </div>
                    <div class="member-info">
                        <h3>Sophia Chen</h3>
                        <p>Founder & CEO</p>
                        <p>With over 15 years of experience in the events industry, Sophia brings vision and strategic direction to ZennEvent.</p>
                    </div>
                </div>
                <div class="team-member">
                    <div class="member-image">
                        <img src="images/marcus.jpeg" alt="Marcus Rodriguez">
                    </div>
                    <div class="member-info">
                        <h3>Marcus Rodriguez</h3>
                        <p>Chief Technology Officer</p>
                        <p>Marcus leads our technical development, ensuring ZennEvent stays at the cutting edge of event technology.</p>
                    </div>
                </div>
                <div class="team-member">
                    <div class="member-image">
                        <img src="images/aisha.jpeg" alt="Aisha Patel">
                    </div>
                    <div class="member-info">
                        <h3>Aisha Patel</h3>
                        <p>Creative Director</p>
                        <p>Aisha's innovative approach to event design has transformed countless client visions into reality.</p>
                    </div>
                </div>
                <div class="team-member">
                    <div class="member-image">
                        <img src="images/david.jpg" alt="David Kim">
                    </div>
                    <div class="member-info">
                        <h3>David Kim</h3>
                        <p>Client Success Manager</p>
                        <p>David ensures that every client receives exceptional support throughout their journey with ZennEvent.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section stats">
        <div class="container">
            <div class="stats-grid">
                <div class="stat-item">
                    <h3>5K+</h3>
                    <p>Events Managed</p>
                </div>
                <div class="stat-item">
                    <h3>98%</h3>
                    <p>Client Satisfaction</p>
                </div>
                
                <div class="stat-item">
                    <h3>12K+</h3>
                    <p>Platform Users</p>
                </div>
            </div>
        </div>
    </section>

    <section class="section testimonials">
        <div class="container">
            <div class="section-header">
                <h2>WHAT OUR TEAM SAYS</h2>
            </div>
            <div class="testimonial-container">
                <div class="testimonial">
                    <p>"ZennEvent transformed our annual corporate conference. The platform's intuitive design helped us manage everything from registration to post-event surveys with remarkable ease. Our team saved countless hours, and our attendees raved about the experience."</p>
                    <div class="testimonial-author">- Sarah Johnson, Director of Events at TechCorp</div>
                </div>
                <div class="testimonial">
                    <p>"As a wedding planner, I've tried numerous planning tools, but ZennEvent is in a league of its own. The attention to detail and comprehensive features have allowed me to scale my business while maintaining the personal touch my clients expect."</p>
                    <div class="testimonial-author">- Michael Torres, Owner of Blissful Weddings</div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer included via JSP -->
    <%@ include file="Footer.jsp"%>
</body>
</html>