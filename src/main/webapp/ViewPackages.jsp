<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="images/logo (3).png">
    <title>Event Packages</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4A76B5;
            --primary-light: #6B8FC9;
            --primary-dark: #345C96;
            --accent-color: #A3C6FF;
            --secondary-color: #73B8FF;
            --text-dark: #2C3E50;
            --text-light: #5D7089;
            --white: #ffffff;
            --gray-light: #F5F9FF;
            --shadow: 0 10px 30px rgba(74, 118, 181, 0.1);
            --hover-shadow: 0 20px 40px rgba(74, 118, 181, 0.18);
        }

        body {
            background-color: #FAFBFD;
            font-family: 'Poppins', -apple-system, BlinkMacSystemFont, system-ui, sans-serif;
            color: var(--text-dark);
            line-height: 1.7;
        }

        .page-header {
            background: linear-gradient(135deg, #F5F9FF, #E8F1FF);
            color: var(--text-dark);
            padding: 120px 0 160px;
            margin-bottom: -80px;
            text-align: center;
            position: relative;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(74, 118, 181, 0.08);
            border-bottom: 4px solid #4A76B5;
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-image: url("data:image/svg+xml,%3Csvg width='180' height='180' viewBox='0 0 180 180' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath d='M81.28 88H68.413l19.298 19.298L81.28 88zm2.107 0h13.226L90 107.838 83.387 88zm15.334 0h12.866l-19.298 19.298L98.72 88zm-32.927-2.207L73.586 78h32.827l.5.5 7.294 7.293L115.414 87l-24.707 24.707-.707.707L64.586 87l1.207-1.207zm2.62.207L74 80.414 79.586 86H68.414l5.586-5.586zm16.706 0l-5.586 5.586h-11.17l5.585-5.586h11.17zm16.706 0l-5.586 5.586h-11.17l5.585-5.586h11.17zM38 59.543V51.697l22.647-20.354L36.487 17H30V7h139v10h-6.513L137.36 31.343 160 51.697v7.846h-.006L137.694 80H98v40h-30v-39.98L38 59.545V59.543zM70.66 60H76v3.5L36.487 93H30V83h6.487L70.66 60z' fill='%234A76B5' fill-opacity='0.05'/%3E%3C/svg%3E");
            z-index: 1;
        }

        .page-header::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            right: 0;
            height: 120px;
            background: var(--white);
            transform: skewY(-4deg);
            z-index: 2;
        }

        .header-title {
            font-family: 'Playfair Display', serif;
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1.2rem;
            color: #4A76B5;
            position: relative;
            z-index: 3;
            letter-spacing: -0.5px;
            text-shadow: 0 4px 15px rgba(74, 118, 181, 0.1);
        }

        .header-subtitle {
            font-size: 1.25rem;
            font-weight: 300;
            max-width: 700px;
            margin: 0 auto;
            position: relative;
            z-index: 3;
            line-height: 1.8;
            color: var(--text-light);
        }

        .container {
            padding: 50px 15px 80px;
            position: relative;
            z-index: 10;
        }

        .add-package-btn {
            position: absolute;
            top: -30px;
            right: 30px;
            background: linear-gradient(135deg, #4A76B5, #345C96);
            color: white;
            border-radius: 50px;
            padding: 16px 32px;
            font-weight: 600;
            box-shadow: 0 10px 25px rgba(74, 118, 181, 0.25);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            border: none;
            z-index: 100;
        }

        .add-package-btn:hover {
            background: linear-gradient(135deg, #4A76B5, #4A76B5);
            box-shadow: 0 15px 35px rgba(74, 118, 181, 0.35);
            transform: translateY(-5px) scale(1.03);
            color: white;
        }

        .card {
            border: none;
            border-radius: 24px;
            box-shadow: var(--shadow);
            overflow: hidden;
            transition: all 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            margin-bottom: 30px;
            height: 100%;
            display: flex;
            flex-direction: column;
            background: var(--white);
            position: relative;
        }

        .card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: var(--hover-shadow);
        }

        .card:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--secondary-color), var(--accent-color));
            z-index: 1;
        }

        .card-header {
            background: linear-gradient(135deg, #4A76B5, #345C96);
            color: white;
            padding: 32px 28px;
            font-size: 1.9rem;
            font-weight: 700;
            font-family: 'Playfair Display', serif;
            position: relative;
            overflow: hidden;
            border: none;
            letter-spacing: 0.5px;
        }

        .card-header::after {
            content: '';
            position: absolute;
            width: 100%;
            height: 5px;
            bottom: 0;
            left: 0;
            background: linear-gradient(90deg, var(--accent-color), var(--primary-light));
            opacity: 0.5;
        }

        .badge {
            background-color: rgba(255, 255, 255, 0.22);
            color: var(--white);
            font-size: 0.9rem;
            padding: 7px 18px;
            border-radius: 50px;
            float: right;
            font-weight: 600;
            margin-top: 5px;
            transition: all 0.3s ease;
            backdrop-filter: blur(5px);
            letter-spacing: 0.5px;
        }

        .badge:hover {
            transform: scale(1.05);
            background-color: rgba(255, 255, 255, 0.3);
        }

        .card-body {
            padding: 35px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .package-description {
            margin-bottom: 30px;
            color: var(--text-light);
            text-align: justify;
            line-height: 1.8;
            flex-grow: 1;
            font-size: 1.05rem;
        }

        .strong {
            font-family: 'Playfair Display', serif;
            font-size: 1.2rem;
            color: #4A76B5;
            font-weight: 600;
        }

        .strong-1 {
            color: var(--secondary-color);
            font-family: 'Playfair Display', serif;
            font-size: 1.2rem;
            font-weight: 600;
        }

        .price-section {
            display: flex;
            align-items: center;
            margin-bottom: 28px;
            padding: 24px;
            background-color: var(--gray-light);
            border-radius: 18px;
            box-shadow: inset 0 0 20px rgba(74, 118, 181, 0.05);
            transition: all 0.4s ease;
        }

        .price-section:hover {
            box-shadow: inset 0 0 25px rgba(74, 118, 181, 0.1);
            transform: translateY(-5px);
        }

        .price {
            font-size: 1.8rem;
            font-weight: bold;
            color: #4A76B5;
            margin: 0;
            flex-grow: 1;
        }

        .price span {
            font-size: 1rem;
            opacity: 0.7;
        }

        .btn-custom {
            background-color: var(--white);
            color: #4A76B5;
            border: 2px solid #4A76B5;
            border-radius: 14px;
            padding: 12px 22px;
            font-size: 0.95rem;
            font-weight: 600;
            transition: all 0.4s ease;
            margin-right: 12px;
            margin-bottom: 10px;
            position: relative;
            overflow: hidden;
            z-index: 1;
        }

        .btn-custom::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
            transition: all 0.8s ease;
            z-index: -1;
        }

        .btn-custom:hover::before {
            left: 100%;
        }

        .btn-custom:hover {
            background-color: #4A76B5;
            color: white;
            transform: translateY(-4px);
            box-shadow: 0 10px 20px rgba(74, 118, 181, 0.25);
        }

        .btn-book {
            background: linear-gradient(135deg, #4A76B5, #345C96);
            color: white;
            border: none;
            padding: 14px 32px;
            font-size: 1.05rem;
            margin-bottom: 10px;
            border-radius: 50px;
            box-shadow: 0 10px 20px rgba(74, 118, 181, 0.2);
            transition: all 0.4s ease;
        }

        .btn-book:hover {
            background: linear-gradient(135deg, #345C96, #345C96);
            transform: translateY(-4px);
            box-shadow: 0 15px 25px rgba(74, 118, 181, 0.3);
            color: white;
        }

        .custom-note {
            margin-top: 28px;
            padding: 24px;
            background-color: var(--gray-light);
            border-radius: 18px;
            border-left: 6px solid var(--secondary-color);
            transition: all 0.4s ease;
            box-shadow: 0 8px 20px rgba(74, 118, 181, 0.07);
        }

        .custom-note:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(74, 118, 181, 0.12);
        }

        .custom-note p {
            margin: 0;
            color: var(--text-light);
            font-size: 1.05rem;
            line-height: 1.8;
        }

        .action-buttons {
            display: flex;
            justify-content: flex-start;
            margin-top: 25px;
            gap: 15px;
            flex-wrap: wrap;
        }

        .icon-button {
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        /* Animations */
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.08); }
            100% { transform: scale(1); }
        }

        .btn-book:hover i {
            animation: pulse 1.2s infinite;
        }
        
        .card:nth-child(odd) {
            animation: fadeInUp 0.8s both;
            animation-delay: calc(0.2s * var(--i));
        }
        
        .card:nth-child(even) {
            animation: fadeInUp 0.8s both;
            animation-delay: calc(0.3s * var(--i));
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 991px) {
            .header-title {
                font-size: 2.5rem;
            }
            .add-package-btn {
                position: relative;
                top: 0;
                right: 0;
                display: block;
                text-align: center;
                margin: -20px auto 40px;
                max-width: 250px;
            }
        }

        @media (max-width: 767px) {
            .page-header {
                padding: 60px 0 120px;
                margin-bottom: -60px;
            }
            .header-title {
                font-size: 2.2rem;
            }
            .card-body {
                padding: 25px;
            }
        }
    </style>
</head>
<body>

<%@ include file="Header.jsp" %>

<div class="page-header">
    <div class="container-fluid">
        <h1 class="header-title">Event Packages</h1>
        <p class="header-subtitle">Browse our carefully curated selection of event packages designed to make your special moments memorable</p>
    </div>
</div>

<div class="container">
    <a href="AddEventPackages.jsp" class="add-package-btn">
        <i class="fas fa-plus"></i> Add New Package
    </a>
    
    <div class="row">
        <c:forEach var="events" items="${allEvents}" varStatus="status">
            <div class="col-lg-4 col-md-6 mb-4" style="--i:${status.index + 1}">
                <div class="card">
                    <div class="card-header">
                        ${events.packageName}
                        <span class="badge">${events.eventType}</span>
                    </div>
                    <div class="card-body">
                        <div class="package-description">
                            <p>
                                We are pleased to offer the <strong class="strong">${events.packageName}</strong>, 
                                a thoughtfully created <strong class="strong-1">${events.eventType}</strong> 
                                package perfect for your special occasion. This package is scheduled for 
                                <strong class="strong">${events.month}</strong> and will be held at the elegant 
                                <strong class="strong">${events.venue}</strong>. It comfortably accommodates up to 
                                <strong class="strong">${events.seats}</strong> guests.
                            </p>
                        </div>
                        
                        <div class="price-section">
                            <p class="price">Rs.${events.price}0 <span>/ package</span></p>
                        </div>
                        
                        <div class="custom-note">
                            <p>
                                <i class="fas fa-magic"></i> Looking for a more personalized experience? We'd be delighted to help you 
                                <strong class="strong">customize your event</strong> to suit your unique preferences and ideas. 
                                Let us bring your vision to life!
                            </p>
                        </div>
                        
                        <div class="action-buttons">
                            <a href="UpdatePackages.jsp?id=${events.id}&eventType=${events.eventType}&packageName=${events.packageName}&month=${events.month}&venue=${events.venue}&seats=${events.seats}&price=${events.price}" class="btn btn-custom icon-button">
                                <i class="fas fa-edit"></i> Update
                            </a>
                            
                            <form action="DeletePackageServlet" method="POST" style="display: inline;">
                                <input type="hidden" name="id" value="${events.id}">
                                <button class="btn btn-custom icon-button">
                                    <i class="fas fa-trash-alt"></i> Delete
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<%@ include file="Footer.jsp" %>
</body>
</html>