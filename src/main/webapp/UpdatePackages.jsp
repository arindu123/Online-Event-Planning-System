<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="icon" href="images/logo (3).png">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Event Package</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4a76b5;
            --primary-dark: #3a5f96;
            --primary-light: #7097cf;
            --text-dark: #2d3748;
            --text-light: #718096;
            --white: #ffffff;
            --border-radius: 12px;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-md: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
            --shadow-lg: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f6f9fe 0%, #edf2fc 100%);
            color: var(--text-dark);
            min-height: 100vh;
        }
        
        .page-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 80px); /* Adjust based on your header height */
            padding: 40px 20px;
        }
        
        .form-container {
            background-color: var(--white);
            width: 480px;
            padding: 0;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow-lg);
            overflow: hidden;
        }
        
        .form-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            padding: 25px 40px;
            color: white;
            position: relative;
        }
        
        .form-header h2 {
            text-align: center;
            margin: 0;
            font-size: 24px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }
        
        .form-header::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--primary-light) 0%, var(--primary) 100%);
        }
        
        .form-body {
            padding: 30px 40px 40px;
        }
        
        .input-group {
            margin-bottom: 20px;
            position: relative;
        }
        
        .input-group:last-child {
            margin-bottom: 30px;
        }
        
        .input-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--text-dark);
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .input-group input {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            background-color: #f8fafc;
            font-size: 15px;
            color: var(--text-dark);
            transition: all 0.3s ease;
            box-shadow: var(--shadow-sm);
        }
        
        .input-group input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(74, 118, 181, 0.15);
            background-color: var(--white);
        }
        
        .input-group input:read-only {
            background-color: #edf2f7;
            border-color: #cbd5e0;
            color: #4a5568;
            cursor: not-allowed;
        }
        
        .input-group input[type="number"] {
            -moz-appearance: textfield;
        }
        
        .input-group input[type="number"]::-webkit-outer-spin-button,
        .input-group input[type="number"]::-webkit-inner-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }
        
        .icon-input {
            position: relative;
        }
        
        .icon-input input {
            padding-left: 45px;
        }
        
        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-light);
            font-size: 18px;
            transition: all 0.3s ease;
        }
        
        .icon-input input:focus + .input-icon {
            color: var(--primary);
        }
        
        .submit-btn {
            display: block;
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(74, 118, 181, 0.25);
            letter-spacing: 0.5px;
            position: relative;
            overflow: hidden;
        }
        
        .submit-btn::before {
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
        
        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(74, 118, 181, 0.35);
        }
        
        .submit-btn:hover::before {
            transform: translateY(0);
        }
        
        .submit-btn:active {
            transform: translateY(1px);
            box-shadow: 0 2px 10px rgba(74, 118, 181, 0.25);
        }
        
        .error-message {
            text-align: center;
            color: #e53e3e;
            margin: -10px 0 20px;
            padding: 8px 12px;
            background-color: #fff5f5;
            border-left: 3px solid #e53e3e;
            border-radius: 4px;
            font-size: 14px;
        }
        
        /* Additional animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .form-container {
            animation: fadeIn 0.5s ease-out;
        }
        
        .input-group {
            animation: fadeIn 0.5s ease-out;
            animation-fill-mode: both;
        }
        
        .input-group:nth-child(1) { animation-delay: 0.1s; }
        .input-group:nth-child(2) { animation-delay: 0.2s; }
        .input-group:nth-child(3) { animation-delay: 0.3s; }
        .input-group:nth-child(4) { animation-delay: 0.4s; }
        .input-group:nth-child(5) { animation-delay: 0.5s; }
        .input-group:nth-child(6) { animation-delay: 0.6s; }
        .input-group:nth-child(7) { animation-delay: 0.7s; }
        
        /* Responsive styles */
        @media (max-width: 576px) {
            .form-container {
                width: 100%;
            }
            
            .form-header {
                padding: 20px 25px;
            }
            
            .form-body {
                padding: 25px;
            }
        }
    </style>
</head>
<body>
<%@ include file="Header.jsp" %>
<div class="page-wrapper">
<%
    String id = request.getParameter("id");
    String eventType = request.getParameter("eventType");
    String packageName = request.getParameter("packageName");
    String month = request.getParameter("month");
    String seats = request.getParameter("seats");
    String price = request.getParameter("price");
    String venue = request.getParameter("venue");
%>
<div class="form-container">
    <div class="form-header">
        <h2>Update Event Package</h2>
    </div>
    <div class="form-body">
    <%
        String error = (String) request.getAttribute("errorMessage");
        if (error != null) {
    %>
        <div class="error-message">
            <i class="fas fa-exclamation-circle"></i> <%= error %>
        </div>
    <%
        }
    %>
        <form action="UpdatePackageServlet" method="post">
            <div class="input-group">
                <label for="id">Package ID</label>
                <div class="icon-input">
                    <input type="text" id="id" name="id" value="<%= id %>" readonly>
                    <i class="fas fa-fingerprint input-icon"></i>
                </div>
            </div>
            
            <div class="input-group">
                <label for="eventType">Event Type</label>
                <div class="icon-input">
                    <input type="text" id="eventType" name="eventType" value="<%= eventType %>" required>
                    <i class="fas fa-glass-cheers input-icon"></i>
                </div>
            </div>
            
            <div class="input-group">
                <label for="packageName">Package Name</label>
                <div class="icon-input">
                    <input type="text" id="packageName" name="packageName" value="<%= packageName %>" required>
                    <i class="fas fa-box-open input-icon"></i>
                </div>
            </div>
            
            <div class="input-group">
                <label for="month">Select Month</label>
                <div class="icon-input">
                    <input type="month" id="month" name="month" value="<%= month %>" required>
                    <i class="far fa-calendar-alt input-icon"></i>
                </div>
            </div>
            
            <div class="input-group">
                <label for="seats">Available Seats</label>
                <div class="icon-input">
                    <input type="number" id="seats" name="seats" min="1" value="<%= seats %>" required>
                    <i class="fas fa-chair input-icon"></i>
                </div>
            </div>
            
            <div class="input-group">
                <label for="price">Price</label>
                <div class="icon-input">
                    <input type="number" id="price" name="price" min="0" step="0.01" value="<%= price %>" required>
                    <i class="fas fa-dollar-sign input-icon"></i>
                </div>
            </div>
            
            <div class="input-group">
                <label for="venue">Venue</label>
                <div class="icon-input">
                    <input type="text" id="venue" name="venue" value="<%= venue %>" required>
                    <i class="fas fa-map-marker-alt input-icon"></i>
                </div>
            </div>
            
            <button type="submit" class="submit-btn">
                <i class="fas fa-sync-alt"></i> Update Package
            </button>
        </form>
    </div>
</div>
</div>
<%@ include file="Footer.jsp" %>
</body>
</html>