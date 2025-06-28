<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="icon" href="images/logo (3).png">
  <title>Event Booking Confirmation</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
  <style>
  
   
    
    /* Original Display Page Styles */
    :root {
        --primary: #6366f1;
        --primary-dark: #4f46e5;
        --secondary: #3730a3;
        --accent: #8b5cf6;
        --light: #f9fafb;
        --dark: #1f2937;
        --success: #10b981;
        --warning: #ef4444;
        --gray: #64748b;
        --light-gray: #e2e8f0;
        --border-radius: 16px;
        --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
        --shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
        --shadow-md: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
        --shadow-lg: 0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1);
    }
    
    body {
        font-family: 'Inter', 'Segoe UI', system-ui, -apple-system, sans-serif;
        background: linear-gradient(135deg, #f5f7ff 0%, #eef2ff 100%);
        color: var(--dark);
        line-height: 1.6;
        min-height: 100vh;
    }
    
    .container {
        max-width: 1200px;
        margin: 3rem auto;
        padding: 0 1.5rem;
    }
    
    .card {
        background: white;
        border-radius: var(--border-radius);
        box-shadow: var(--shadow-md);
        padding: 2rem;
        margin-bottom: 2rem;
        border: 1px solid rgba(0, 0, 0, 0.03);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .card:hover {
        transform: translateY(-5px);
        box-shadow: var(--shadow-lg);
    }
    
    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 2.5rem;
        padding-bottom: 1.5rem;
        border-bottom: 1px solid var(--light-gray);
    }
    
    .header h1 {
        color: var(--primary);
        font-weight: 700;
        font-size: 2rem;
        position: relative;
    }
    
    .header h1:after {
        content: '';
        position: absolute;
        bottom: -8px;
        left: 0;
        width: 60px;
        height: 3px;
        background: linear-gradient(90deg, var(--primary) 0%, var(--accent) 100%);
        border-radius: 10px;
    }
    
    .badge {
        display: inline-flex;
        align-items: center;
        padding: 0.5rem 1.25rem;
        border-radius: 50px;
        font-size: 0.875rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        gap: 0.5rem;
        box-shadow: var(--shadow-sm);
    }
    
    .badge-success {
        background: linear-gradient(135deg, rgba(16, 185, 129, 0.15) 0%, rgba(5, 150, 105, 0.15) 100%);
        color: var(--success);
        border: 1px solid rgba(16, 185, 129, 0.3);
    }
    
    .profile-grid {
        display: grid;
        grid-template-columns: 320px 1fr;
        gap: 2.5rem;
    }
    
    .profile-sidebar {
        display: flex;
        flex-direction: column;
        gap: 2rem;
    }
    
    .user-card {
        text-align: center;
        padding: 2.5rem 1.5rem;
        background: linear-gradient(135deg, #f9fafb 0%, #f3f4f6 100%);
    }
    
    .user-avatar {
        width: 128px;
        height: 128px;
        border-radius: 50%;
        object-fit: cover;
        margin: 0 auto 1.5rem;
        border: 4px solid white;
        box-shadow: var(--shadow);
        transition: transform 0.3s ease;
    }
    
    .user-card:hover .user-avatar {
        transform: scale(1.05);
    }
    
    .user-name {
        font-size: 1.5rem;
        font-weight: 700;
        margin-bottom: 1rem;
        color: var(--dark);
        position: relative;
        display: inline-block;
    }
    
    .user-name:after {
        content: '';
        position: absolute;
        bottom: -8px;
        left: 50%;
        transform: translateX(-50%);
        width: 40px;
        height: 2px;
        background: var(--primary);
    }
    
    .user-meta {
        color: var(--gray);
        font-size: 1rem;
        margin-bottom: 0.5rem;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 0.5rem;
    }
    
    .user-meta i {
        color: var(--primary);
    }
    
    .info-card {
        padding: 2rem;
        background: linear-gradient(135deg, #eef2ff 0%, #e0e7ff 100%);
        border-left: 4px solid var(--primary);
    }
    
    .info-card h3 {
        font-size: 1.25rem;
        margin-bottom: 1.5rem;
        color: var(--dark);
        font-weight: 600;
    }
    
    .checklist {
        list-style: none;
    }
    
    .checklist li {
        position: relative;
        padding-left: 2rem;
        margin-bottom: 1rem;
        display: flex;
        align-items: center;
        font-weight: 500;
    }
    
    .checklist li:before {
        content: "✓";
        display: flex;
        align-items: center;
        justify-content: center;
        position: absolute;
        left: 0;
        width: 22px;
        height: 22px;
        background-color: var(--success);
        color: white;
        border-radius: 50%;
        font-size: 0.75rem;
        font-weight: bold;
    }
    
    .booking-overview {
        margin-bottom: 2.5rem;
    }
    
    .booking-title {
        font-size: 1.5rem;
        font-weight: 700;
        margin-bottom: 1.5rem;
        color: var(--dark);
        position: relative;
        padding-left: 1rem;
        display: inline-block;
    }
    
    .booking-title:before {
        content: '';
        position: absolute;
        left: 0;
        top: 0;
        height: 100%;
        width: 4px;
        background: var(--primary);
        border-radius: 4px;
    }
    
    .booking-message {
        background: linear-gradient(135deg, rgba(99, 102, 241, 0.08) 0%, rgba(139, 92, 246, 0.08) 100%);
        padding: 1.5rem;
        border-radius: 12px;
        margin-bottom: 1.5rem;
        border-left: 4px solid var(--primary);
        box-shadow: var(--shadow-sm);
    }
    
    .booking-message p {
        font-size: 1.05rem;
        line-height: 1.7;
    }
    
    .reviews-container {
        margin-top: 2rem;
    }
    
    .reviews-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
        gap: 1.5rem;
    }
    
    .review-card {
        background: linear-gradient(135deg, #f9fafb 0%, #f3f4f6 100%);
        border-radius: 16px;
        padding: 2rem;
        box-shadow: var(--shadow);
        border: 1px solid rgba(0, 0, 0, 0.02);
        position: relative;
        overflow: hidden;
    }
    
    .review-card:before {
        content: """;
        position: absolute;
        top: -15px;
        left: 10px;
        font-size: 8rem;
        font-family: 'Georgia', serif;
        color: rgba(99, 102, 241, 0.07);
        line-height: 1;
    }
    
    .review-text {
        font-style: italic;
        margin-bottom: 1.5rem;
        color: var(--dark);
        position: relative;
        z-index: 1;
        font-size: 1.05rem;
        line-height: 1.7;
    }
    
    .review-author {
        font-weight: 600;
        color: var(--primary);
        margin-bottom: 0.25rem;
    }
    
    .review-date {
        color: var(--gray);
        font-size: 0.875rem;
    }
    
    /* Payment Section */
    .payment-card {
        background: linear-gradient(135deg, #eef2ff 0%, #ddd6fe 100%);
        border: 1px solid rgba(99, 102, 241, 0.2);
        padding: 3rem 2rem;
        text-align: center;
        border-radius: 20px;
    }
    
    .payment-header {
        margin-bottom: 2rem;
    }
    
    .payment-title {
        font-size: 1.75rem;
        font-weight: 700;
        color: var(--dark);
        margin-bottom: 0.75rem;
    }
    
    .payment-subtitle {
        color: var(--gray);
        font-size: 1.1rem;
        max-width: 600px;
        margin: 0 auto;
    }
    
    .payment-amount {
        font-size: 3rem;
        font-weight: 800;
        color: var(--primary);
        margin: 2rem 0;
        text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        position: relative;
        display: inline-block;
    }
    
    .payment-amount:after {
        content: '';
        position: absolute;
        bottom: -10px;
        left: 50%;
        transform: translateX(-50%);
        width: 80px;
        height: 3px;
        background: linear-gradient(90deg, var(--primary) 0%, var(--accent) 100%);
        border-radius: 10px;
    }
    
    .payment-amount small {
        font-size: 1.1rem;
        color: var(--gray);
        font-weight: 500;
        margin-left: 0.5rem;
    }
    
    .payment-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 1rem 2.5rem;
        background: linear-gradient(135deg, var(--primary) 0%, var(--accent) 100%);
        color: white;
        border: none;
        border-radius: 50px;
        font-size: 1.1rem;
        font-weight: 600;
        cursor: pointer;
        box-shadow: 0 10px 20px rgba(99, 102, 241, 0.3);
        transition: all 0.3s ease;
        position: relative;
        overflow: hidden;
        gap: 0.75rem;
    }
    
    .payment-btn:before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: linear-gradient(135deg, rgba(255, 255, 255, 0.2) 0%, rgba(255, 255, 255, 0) 100%);
        transform: translateY(-100%);
        transition: transform 0.6s ease;
    }
    
    .payment-btn:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 30px rgba(99, 102, 241, 0.4);
    }
    
    .payment-btn:hover:before {
        transform: translateY(0);
    }
    
    .payment-btn:active {
        transform: translateY(1px);
    }
    
    .payment-btn i {
        font-size: 1.1rem;
        transition: transform 0.3s ease;
    }
    
    .payment-btn:hover i {
        transform: translateX(5px);
    }
    
    .payment-methods {
        display: flex;
        justify-content: center;
        gap: 1.5rem;
        margin-top: 2.5rem;
        flex-wrap: wrap;
    }
    
    .payment-method {
        width: 60px;
        height: 40px;
        object-fit: contain;
        filter: grayscale(0%);
        opacity: 0.7;
        transition: all 0.3s ease;
        cursor: pointer;
    }
    
    .payment-method:hover {
        filter: grayscale(100%);
        opacity: 1;
        transform: scale(1.1);
    }
    
    /* Booking Table */
    .booking-table-container {
        margin-top: 1rem;
        border-radius: var(--border-radius);
        overflow: hidden;
        box-shadow: var(--shadow-md);
    }
    
    .booking-table {
        width: 100%;
        border-collapse: collapse;
        background: white;
    }
    
    .booking-table th {
        background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
        color: white;
        padding: 1.25rem 1rem;
        text-align: left;
        font-weight: 600;
        font-size: 0.95rem;
        letter-spacing: 0.5px;
        text-transform: uppercase;
    }
    
    .booking-table th:first-child {
        border-top-left-radius: 8px;
    }
    
    .booking-table th:last-child {
        border-top-right-radius: 8px;
    }
    
    .booking-table td {
        padding: 1.25rem 1rem;
        border-bottom: 1px solid var(--light-gray);
        vertical-align: middle;
        font-size: 0.95rem;
    }
    
    .booking-table tr:last-child td {
        border-bottom: none;
    }
    
    .booking-table tr:hover td {
        background-color: rgba(99, 102, 241, 0.05);
    }
    
    .booking-table tr:nth-child(even) td {
        background-color: rgba(249, 250, 251, 0.8);
    }
    
    .booking-table tr:nth-child(even):hover td {
        background-color: rgba(99, 102, 241, 0.05);
    }
    
    .action-btns {
        display: flex;
        gap: 0.75rem;
    }
    
    .action-btn {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 0.6rem 1.25rem;
        border-radius: 8px;
        font-size: 0.9rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.2s ease;
        border: none;
        gap: 0.5rem;
    }
    
    .action-btn i {
        font-size: 0.9rem;
    }
    
    .btn-primary {
        background-color: rgba(99, 102, 241, 0.1);
        color: var(--primary);
        border: 1px solid rgba(99, 102, 241, 0.2);
    }
    
    .btn-primary:hover {
        background-color: var(--primary);
        color: white;
        border-color: var(--primary);
    }
    
    .btn-danger {
        background-color: rgba(239, 68, 68, 0.1);
        color: var(--warning);
        border: 1px solid rgba(239, 68, 68, 0.2);
    }
    
    .btn-danger:hover {
        background-color: var(--warning);
        color: white;
        border-color: var(--warning);
    }
    
    .empty-state {
        text-align: center;
        padding: 4rem 2rem;
        color: var(--gray);
        background: linear-gradient(135deg, #f9fafb 0%, #f3f4f6 100%);
        border-radius: var(--border-radius);
    }
    
    .empty-state i {
        font-size: 4rem;
        margin-bottom: 1.5rem;
        color: rgba(99, 102, 241, 0.2);
    }
    
    .empty-state h3 {
        font-size: 1.5rem;
        font-weight: 600;
        margin-bottom: 1rem;
        color: var(--dark);
    }
    
    .empty-state p {
        font-size: 1.1rem;
        max-width: 500px;
        margin: 0 auto;
    }
    
    /* Responsive */
    @media (max-width: 992px) {
        .profile-grid {
            grid-template-columns: 1fr;
        }
        
        .profile-sidebar {
            max-width: 500px;
            margin: 0 auto;
        }
    }
    
    @media (max-width: 768px) {
        .header {
            flex-direction: column;
            align-items: flex-start;
            gap: 1rem;
        }
        
        .header h1:after {
            bottom: -6px;
        }
        
        .badge {
            align-self: flex-start;
        }
        
        .booking-table-container {
            overflow-x: auto;
        }
        
        .booking-table {
            min-width: 800px;
        }
        
        .payment-amount {
            font-size: 2.5rem;
        }
    }
    
    @media (max-width: 480px) {
        .container {
            padding: 0 1rem;
            margin: 1.5rem auto;
        }
        
        .card, .user-card, .info-card, .review-card {
            padding: 1.5rem;
        }
        
        .payment-card {
            padding: 2rem 1.5rem;
        }
        
        .user-avatar {
            width: 100px;
            height: 100px;
        }
        
        .user-name {
            font-size: 1.35rem;
        }
        
        .payment-amount {
            font-size: 2rem;
        }
        
        .payment-btn {
            padding: 0.85rem 2rem;
            font-size: 1rem;
        }
        
        .reviews-grid {
            grid-template-columns: 1fr;
        }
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
  </style>
</head>
<body>

 <%@ include file="Header.jsp" %>
    <div class="container">
        <div class="card">
            <div class="header">
                <h1>Event Booking Confirmation</h1>
                <span class="badge badge-success"><i class="fas fa-check-circle"></i> Confirmed</span>
            </div>
            
            <div class="profile-grid">
                <div class="profile-sidebar">
                    <div class="card user-card">
                        <img src="images/booking.png" alt="User" class="user-avatar">
                        <c:if test="${not empty custermer_datas}">
                            <c:set var="last" value="${fn:length(custermer_datas) - 1}" />
                            <c:set var="custermer_data" value="${custermer_datas[last]}" />
                            <h2 class="user-name">${custermer_data.type} Event</h2>
                        </c:if>
                        <c:if test="${empty custermer_datas}">
                            <h2 class="user-name">No Booking Type</h2>
                        </c:if>
                        
                        <c:if test="${not empty custermer_datas}">
                            <p class="user-meta"><i class="fas fa-users"></i> ${custermer_data.attendees} Guests</p>
                            <p class="user-meta"><i class="far fa-calendar-alt"></i> ${custermer_data.date}</p>
                            <p class="user-meta"><i class="fas fa-map-marker-alt"></i> ${custermer_data.venue}</p>
                        </c:if>
                    </div>
                    
                    <div class="card info-card">
                        <h3>Your Confirmed Information</h3>
                        <ul class="checklist">
                            <li>Identity Verified</li>
                            <li>Email Address Confirmed</li>
                            <li>Phone Number Verified</li>
                        </ul>
                    </div>
                </div>
                
                <div class="profile-content">
                    <div class="booking-overview">
                        <h3 class="booking-title">Booking Overview</h3>
                        <c:if test="${not empty custermer_datas}">
                            <div class="booking-message">
                                <p>Dear customer, your ${custermer_data.type} event has been successfully booked. Our team will contact you shortly to finalize the details.</p>
                            </div>
                        </c:if>
                    </div>
                    
                    <div class="reviews-container">
                        <h3 class="booking-title">Terms and Conditions</h3>
                        <div class="reviews-grid">
                            <div class="card review-card">
                                <p class="review-text">"The total cost provided is an estimate and may be adjusted based on final requirements. We'll confirm your order and contact you via email for next steps."</p>
                                <p class="review-author">- Event Planner</p>
                                <p class="review-date">October 2024</p>
                            </div>
                            <div class="card review-card">
                                <p class="review-text">"Changes or cancellations must be made at least 3 working days prior to the event date using the options below."</p>
                                <p class="review-author">- Event Manager</p>
                                <p class="review-date">March 2024</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Payment Section -->
        <c:if test="${not empty custermer_datas}">
            <div class="card payment-card">
                <div class="payment-header">
                    <h3 class="payment-title">Secure Your Booking</h3>
                    <p class="payment-subtitle">Please make an advance payment to confirm your reservation</p>
                </div>
                
                <div class="payment-amount">
                    ${custermer_data.totalCost} <small>(25% advance required)</small>
                </div>
                
                <form action="PaymentInsert.jsp" method="post">
                    <input type="hidden" name="bookingId" value="${custermer_data.id}">
                    <input type="hidden" name="amount" value="${custermer_data.totalCost}">
                    <button type="submit" class="payment-btn">
                        Pay Advance Now <i class="fas fa-arrow-right"></i>
                    </button>
                </form>
                
                <div class="payment-methods">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/5/5e/Visa_Inc._logo.svg" alt="Visa" class="payment-method">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/2/2a/Mastercard-logo.svg" alt="Mastercard" class="payment-method">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/b/b5/PayPal.svg" alt="PayPal" class="payment-method">
                    <img src="images/g.png" alt="Google Pay" class="payment-method">
                    <img src="https://upload.wikimedia.org/wikipedia/commons/f/fa/Apple_logo_black.svg" alt="Apple Pay" class="payment-method">
                </div>
            </div>
        </c:if>
        
        <div class="card">
            <h3 class="booking-title">Booking Details</h3>
            
            <c:if test="${not empty custermer_datas}">
                <div class="booking-table-container">
                    <table class="booking-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Event Type</th>
                                <th>Date</th>
                                <th>Venue</th>
                                <th>Options</th>
                                <th>Notes</th>
                                <th>Attendees</th>
                                <th>Total Cost</th>
                                <th>Start Time</th>
                                <th>End Time</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:set var="last" value="${fn:length(custermer_datas) - 1}" />
                            <c:set var="custermer_data" value="${custermer_datas[last]}" />
                            <tr>
                                <td>${custermer_data.id}</td>
                                <td>${custermer_data.type}</td>
                                <td>${custermer_data.date}</td>
                                <td>${custermer_data.venue}</td>
                                <td>${custermer_data.optinal}</td>
                                <td>${custermer_data.notes}</td>
                                <td>${custermer_data.attendees}</td>
                                <td>${custermer_data.totalCost}</td>
                                <td>${custermer_data.startTime}</td>
                                <td>${custermer_data.endTime}</td>
                                <td>
                                    <div class="action-btns">
                                    <a href="update.jsp?id=${custermer_data.id}&type=${custermer_data.type}&date=${custermer_data.date}&venue=${custermer_data.venue}&optinal=${custermer_data.optinal}&attendees=${custermer_data.attendees}&totalCost=${custermer_data.totalCost}&startTime=${custermer_data.startTime}&endTime=${custermer_data.endTime}" 
                                           class="action-btn btn-primary">
                                            <i class="fas fa-edit"></i> Edit
                                        </a>
                                        <form action="BookingDeleteServlet" method="post" style="display:inline;">
                                            <input type="hidden" name="id" value="${custermer_data.id}">
                                            <button type="submit" class="action-btn btn-danger">
                                                <i class="fas fa-trash-alt"></i> Delete
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </c:if>
            
            <c:if test="${empty custermer_datas}">
                <div class="empty-state">
                    <i class="far fa-calendar-times"></i>
                    <h3>No Booking Data Available</h3>
                    <p>You haven't made any bookings yet.</p>
                </div>
            </c:if>
        </div>
    </div>
    
    <!-- Back to top button -->
    <a href="#" class="back-to-top">
        <i class="fas fa-arrow-up"></i>
    </a>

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
     <%@ include file="Footer.jsp" %>
</body>
</html>