<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="images/logo (3).png">
    <title>Contact Us | ZennEvent</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4a76b5;
            --secondary-color: #3a67a4;
            --accent-color: #6b8fc9;
            --light-color: #e8f0fb;
            --dark-color: #333;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f9fafb;
        }
        
        .hero-section {
            background: linear-gradient(135deg, rgba(74, 118, 181, 0.95) 0%, rgba(107, 143, 201, 0.85) 100%), url('images/wedding-event.webp') center/cover no-repeat;
            color: white;
            padding: 6rem 0;
            border-radius: 0 0 2rem 2rem;
            margin-bottom: 2rem;
        }
        
        .contact-form {
            background-color: white;
            border-radius: 1rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            padding: 2.5rem;
        }
        
        .form-control {
            border-radius: 0.5rem;
            padding: 0.8rem 1.2rem;
            border: 1px solid #e2e8f0;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(74, 118, 181, 0.25);
        }
        
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            border-radius: 0.5rem;
            padding: 0.8rem 1.5rem;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
            transform: translateY(-2px);
        }
        
        .contact-info-card {
            background-color: white;
            border-radius: 1rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
            padding: 2rem;
            height: 100%;
            transition: all 0.3s ease;
        }
        
        .contact-info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }
        
        .contact-icon {
            width: 60px;
            height: 60px;
            background-color: rgba(74, 118, 181, 0.1);
            color: var(--primary-color);
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.5rem;
            margin-bottom: 1.5rem;
        }
        
        .social-icons a {
            display: inline-flex;
            width: 40px;
            height: 40px;
            background-color: rgba(74, 118, 181, 0.1);
            color: var(--primary-color);
            border-radius: 50%;
            justify-content: center;
            align-items: center;
            margin-right: 0.5rem;
            transition: all 0.3s ease;
        }
        
        .social-icons a:hover {
            background-color: var(--primary-color);
            color: white;
            transform: translateY(-3px);
        }
        
        .faq-accordion .accordion-button:not(.collapsed) {
            background-color: rgba(74, 118, 181, 0.05);
            color: var(--primary-color);
            box-shadow: none;
        }
        
        .faq-accordion .accordion-button:focus {
            box-shadow: none;
            border-color: rgba(74, 118, 181, 0.1);
        }
        
        .map-container {
            height: 300px;
            border-radius: 1rem;
            overflow: hidden;
        }
        
        footer {
            background-color: var(--dark-color);
            color: white;
            padding: 3rem 0 2rem;
        }
        
        .floating-action {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            z-index: 999;
        }
        
        .floating-action .btn {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 1.5rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
        }
        
        .get-in-touch {
            color: white;
            font-weight: 700;
        }
    </style>
</head>
<body>
    <%@ include file="Header.jsp"%>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container text-center">
            <h1 class="display-4 fw-bold mb-3 get-in-touch">Get in Touch</h1>
            <p class="lead mb-4">We'd love to hear from you. Let us know how we can help with your next event.</p>
            <div class="d-flex justify-content-center">
                <a href="#contact-form" class="btn btn-light btn-lg px-4 me-2">
                    <i class="fas fa-envelope me-2"></i>Send Message
                </a>
                <a href="tel:+11234567890" class="btn btn-outline-light btn-lg px-4">
                    <i class="fas fa-phone-alt me-2"></i>Call Us
                </a>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section class="py-5">
        <div class="container">
            <div class="row g-4">
                <!-- Contact Information Cards -->
                <div class="col-lg-4">
                    <div class="row g-4">
                        <div class="col-lg-12 col-md-4">
                            <div class="contact-info-card">
                                <div class="contact-icon">
                                    <i class="fas fa-map-marker-alt"></i>
                                </div>
                                <h4>Our Location</h4>
                                <p class="text-muted mb-0">123 Event Avenue, Colombo 7<br></p>
                            </div>
                        </div>
                        <div class="col-lg-12 col-md-4">
                            <div class="contact-info-card">
                                <div class="contact-icon">
                                    <i class="fas fa-phone-alt"></i>
                                </div>
                                <h4>Call Us</h4>
                                <p class="text-muted mb-0">+94 77 456-7890<br>+94 11 654-3210</p>
                            </div>
                        </div>
                        <div class="col-lg-12 col-md-4">
                            <div class="contact-info-card">
                                <div class="contact-icon">
                                    <i class="fas fa-envelope"></i>
                                </div>
                                <h4>Email Us</h4>
                                <p class="text-muted mb-0">info@zennEvent.com<br>support@zennEvent.com</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Contact Form -->
                <div class="col-lg-8">
                    <div class="contact-form" id="contact-form">
                        <h2 class="mb-4">Send Us a Message</h2>
                        <form action="processContact.jsp" method="post">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <div class="form-floating mb-3">
                                        <input type="text" class="form-control" id="name" name="name" placeholder="Your Name" required>
                                        <label for="name"><i class="fas fa-user me-2"></i>Your Name</label>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating mb-3">
                                        <input type="email" class="form-control" id="email" name="email" placeholder="Your Email" required>
                                        <label for="email"><i class="fas fa-envelope me-2"></i>Your Email</label>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating mb-3">
                                        <input type="tel" class="form-control" id="phone" name="phone" placeholder="Your Phone">
                                        <label for="phone"><i class="fas fa-phone-alt me-2"></i>Your Phone</label>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-floating mb-3">
                                        <select class="form-select" id="subject" name="subject" required>
                                            <option value="" selected disabled>Select a subject</option>
                                            <option value="General Inquiry">General Inquiry</option>
                                            <option value="Event Planning">Event Planning</option>
                                            <option value="Venue Booking">Venue Booking</option>
                                            <option value="Pricing">Pricing & Packages</option>
                                            <option value="Technical Support">Technical Support</option>
                                        </select>
                                        <label for="subject"><i class="fas fa-tag me-2"></i>Subject</label>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <div class="form-floating mb-3">
                                        <textarea class="form-control" id="message" name="message" placeholder="Your Message" style="height: 150px" required></textarea>
                                        <label for="message"><i class="fas fa-comment-alt me-2"></i>Your Message</label>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <div class="form-check mb-3">
                                        <input class="form-check-input" type="checkbox" id="newsletter" name="newsletter">
                                        <label class="form-check-label text-muted" for="newsletter">
                                            Subscribe to our newsletter for updates on events and promotions
                                        </label>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <button type="submit" class="btn btn-primary btn-lg">
                                        <i class="fas fa-paper-plane me-2"></i>Send Message
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Map & FAQ Section -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="row g-4">
                <div class="col-lg-6">
                    <h3 class="mb-4">Find Us</h3>
                    <div class="map-container">
      
                        <img src="images/" alt="Map Location" class="img-fluid w-100 h-100 object-fit-cover">
                    </div>
                </div>
                <div class="col-lg-6">
                    <h3 class="mb-4">Frequently Asked Questions</h3>
                    <div class="accordion faq-accordion" id="faqAccordion">
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingOne">
                                <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
                                    <i class="fas fa-question-circle me-2"></i> How far in advance should I book my event?
                                </button>
                            </h2>
                            <div id="collapseOne" class="accordion-collapse collapse show" aria-labelledby="headingOne" data-bs-parent="#faqAccordion">
                                <div class="accordion-body">
                                    We recommend booking at least 3-6 months in advance for medium to large events to ensure venue availability and proper planning time. For smaller events, 1-2 months notice is usually sufficient.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingTwo">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                                    <i class="fas fa-dollar-sign me-2"></i> What payment methods do you accept?
                                </button>
                            </h2>
                            <div id="collapseTwo" class="accordion-collapse collapse" aria-labelledby="headingTwo" data-bs-parent="#faqAccordion">
                                <div class="accordion-body">
                                    We accept credit cards, bank transfers, and PayPal. A 25% deposit is required to secure your booking, with the full payment due 14 days before the event.
                                </div>
                            </div>
                        </div>
                        <div class="accordion-item">
                            <h2 class="accordion-header" id="headingThree">
                                <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
                                    <i class="fas fa-calendar-times me-2"></i> What is your cancellation policy?
                                </button>
                            </h2>
                            <div id="collapseThree" class="accordion-collapse collapse" aria-labelledby="headingThree" data-bs-parent="#faqAccordion">
                                <div class="accordion-body">
                                    Cancellations made 30+ days before the event receive a full refund minus a 10% service fee. Cancellations 15-29 days before receive a 50% refund. Cancellations less than 14 days before are non-refundable.
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

     <!-- Social Media Section -->
    <section class="py-5">
        <div class="container text-center">
            <h3 class="mb-4">Connect With Us</h3>
            <p class="text-muted mb-4">Follow us on social media for event inspiration, tips, and updates</p>
            <div class="social-icons mb-4">
                <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
                <a href="#" aria-label="Whatsapp"><i class="fab fa-whatsapp"></i></a>
                <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
                <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
                <a href="#" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
            </div>
            <p class="text-muted">Tag us in your events using <span class="fw-bold">#ZennEvents</span></p>
        </div>
    </section>

    <!-- Floating Action Button -->
    <div class="floating-action">
        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#chatModal">
            <i class="fas fa-comment-alt"></i>
        </button>
    </div>

    <!-- Chat Modal -->
    <div class="modal fade" id="chatModal" tabindex="-1" aria-labelledby="chatModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title" id="chatModalLabel"><i class="fas fa-comment-alt me-2"></i>Live Chat</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="text-center">Our support team is online and ready to help you!</p>
                    <form>
                        <div class="mb-3">
                            <label for="chatName" class="form-label">Name</label>
                            <input type="text" class="form-control" id="chatName" required>
                        </div>
                        <div class="mb-3">
                            <label for="chatEmail" class="form-label">Email</label>
                            <input type="email" class="form-control" id="chatEmail" required>
                        </div>
                        <div class="mb-3">
                            <label for="chatMessage" class="form-label">Message</label>
                            <textarea class="form-control" id="chatMessage" rows="3" required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Start Chat</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/js/bootstrap.bundle.min.js"></script>
    <%@ include file="Footer.jsp"%>
</body>
</html>