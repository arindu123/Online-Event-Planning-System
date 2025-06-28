<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <link rel="icon" href="images/logo (3).png">
    <title>Register | ZennEvent</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');

        :root {
            --primary-color: #4a76b5; /* Blue color from login page */
            --secondary-color: #ffffff;
            --accent-color: #6366f1; /* Purple accent for variety */
            --text-color: #333333;
            --light-gray: #f8fafc;
            --border-color: #e2e8f0;
            --input-focus: #e8f0fe;
            --success-color: #10b981;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Inter', sans-serif;
            background-color: var(--light-gray);
            color: var(--text-color);
        }

        .main-content {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 80px);
            padding: 40px 20px;
        }

        .register-wrapper {
            display: flex;
            background-color: white;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.08);
            overflow: hidden;
            max-width: 1000px;
            width: 100%;
            margin: 20px;
            position: relative;
        }

        .register-image {
            flex: 1;
            background: url('images/loginImg.jpg') no-repeat center center;
            background-size: cover;
            min-height: 600px;
            position: relative;
        }
        
        .register-image::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(74, 118, 181, 0.7), rgba(99, 102, 241, 0.6));
        }

        .register-image-content {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px;
            z-index: 2;
            color: white;
            text-align: center;
        }

        .register-image-content h2 {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 20px;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
        }

        .register-image-content p {
            font-size: 18px;
            max-width: 400px;
            line-height: 1.6;
            text-shadow: 0 1px 2px rgba(0, 0, 0, 0.2);
        }

        .register-form-container {
            flex: 1.2;
            padding: 40px;
            display: flex;
            flex-direction: column;
        }

        .register-header {
            margin-bottom: 30px;
        }

        .register-header h1 {
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 12px;
            color: var(--primary-color);
            text-align: center;
        }

        .register-header p {
            font-size: 16px;
            color: #64748b;
            text-align: center;
            margin-bottom: 8px;
        }

        .register-form {
            width: 100%;
        }

        .form-row {
            display: flex;
            gap: 16px;
            margin-bottom: 16px;
        }

        .form-group {
            flex: 1;
            margin-bottom: 20px;
        }

        .register-form label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            font-size: 14px;
            color: #4b5563;
        }

        .register-form input, .register-form select {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid var(--border-color);
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
            background-color: #f9fafb;
        }

        .register-form input:focus, .register-form select:focus {
            outline: none;
            border-color: var(--primary-color);
            background-color: var(--input-focus);
            box-shadow: 0 0 0 3px rgba(74, 118, 181, 0.1);
        }

        .terms-checkbox {
            display: flex;
            align-items: flex-start;
            margin: 24px 0;
        }

        .terms-checkbox input {
            width: auto;
            margin-right: 10px;
            margin-top: 5px;
        }

        .terms-checkbox label {
            font-size: 14px;
            line-height: 1.5;
            color: #64748b;
        }

        .terms-checkbox a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 500;
        }

        .terms-checkbox a:hover {
            text-decoration: underline;
        }

        .register-btn {
            width: 100%;
            background-color: var(--primary-color);
            color: white;
            padding: 14px;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            margin-bottom: 24px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .register-btn:hover {
            background-color: #3b5f92;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 118, 181, 0.2);
        }

        .register-btn:active {
            transform: translateY(0);
        }

        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            color: #94a3b8;
            font-size: 14px;
            margin: 16px 0;
        }

        .divider::before,
        .divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #e2e8f0;
            margin: 0 10px;
        }

        .login-link {
            text-align: center;
            font-size: 15px;
            color: #64748b;
            margin-top: 10px;
        }

        .login-link a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
            color: #3b5f92;
            text-decoration: underline;
        }

        .error-message {
            background-color: #fee2e2;
            color: #ef4444;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            text-align: center;
        }

        .benefits {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin: 20px 0;
        }

        .benefit-item {
            display: flex;
            align-items: center;
            font-size: 14px;
            color: #4b5563;
        }

        .benefit-icon {
            width: 20px;
            height: 20px;
            background-color: #dbeafe;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 8px;
            color: var(--primary-color);
        }

        .password-requirements {
            font-size: 12px;
            margin-top: 8px;
            color: #64748b;
        }

        .strength-meter {
            height: 4px;
            width: 100%;
            background-color: #e2e8f0;
            margin-top: 8px;
            border-radius: 2px;
            overflow: hidden;
        }

        .strength-meter div {
            height: 100%;
            width: 0%;
            transition: width 0.3s ease;
        }

        @media (max-width: 920px) {
            .register-wrapper {
                flex-direction: column;
            }
            
            .register-image {
                min-height: 200px;
            }
            
            .register-form-container {
                padding: 30px 20px;
            }
            
            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>
</head>
<body>

<%@ include file="Header.jsp" %>

<div class="main-content">
    <div class="register-wrapper">
        <div class="register-image">
            <div class="register-image-content">
                <h2>Join ZennEvent Today</h2>
                <p>Create unforgettable events and manage them with ease. Your journey to perfect event planning starts here.</p>
            </div>
        </div>

        <div class="register-form-container">
            <div class="register-header">
                <h1>Create Your Account</h1>
                <p>Fill in the details below to get started</p>
                <%
                    String error = (String) request.getAttribute("errorMessage");
                    if (error != null) {
                %>
                    <div class="error-message"><%= error %></div>
                <%
                    }
                %>
            </div>
            <form class="register-form" action="AddCustomerServlet" method="post">
                <div class="form-row">
                    <div class="form-group">
                        <label for="firstName">First Name</label>
                        <input type="text" id="uName" name="uName" placeholder="John" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="uEmail" name="uEmail" placeholder="john.doe@example.com" required>
                </div>
                
                <div class="form-group">
                    <label for="phoneNumber">Phone Number</label>
                    <input type="tel" id="uPhone" name="uPhone" placeholder="+1 123 456 7890">
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input type="password" id="uPassword" name="uPassword" placeholder="Create a password" required>
                        <div class="password-requirements">
                            Must be at least 8 characters with numbers and letters
                        </div>
                        <div class="strength-meter">
                            <div id="strength-bar"></div>
                        </div>
                    </div>
                    <div class="form-group">
                        <label for="confirmPassword">Confirm Password</label>
                        <input type="password" id="uConfPassword" name="uConfPassword" placeholder="Confirm your password" required>
                    </div>
                </div>
                
                <div class="terms-checkbox">
                    <input type="checkbox" id="terms" name="terms" required>
                    <label for="terms">
                        I agree to the Terms of Service and Privacy Policy
                    </label>
                </div>

                <button type="submit" class="register-btn">Create Account</button>
                
                <div class="benefits">
                    <div class="benefit-item">
                        <span class="benefit-icon">✓</span>
                        <span>Create custom events</span>
                    </div>
                    <div class="benefit-item">
                        <span class="benefit-icon">✓</span>
                        <span>Track event analytics</span>
                    </div>
                    <div class="benefit-item">
                        <span class="benefit-icon">✓</span>
                        <span>24/7 customer support</span>
                    </div>
                </div>
            </form>

            <div class="divider">or</div>

            <div class="login-link">
                Already have an account? <a href="login.jsp">Sign in</a>
            </div>
        </div>
    </div>
</div>

<script>
// Simple password strength meter
document.getElementById('uPassword').addEventListener('input', function() {
    const password = this.value;
    const strengthBar = document.getElementById('strength-bar');
    
    // Calculate strength
    let strength = 0;
    if (password.length >= 8) strength += 25;
    if (password.match(/[A-Z]/)) strength += 25;
    if (password.match(/[0-9]/)) strength += 25;
    if (password.match(/[^A-Za-z0-9]/)) strength += 25;
    
    // Update strength bar
    strengthBar.style.width = strength + '%';
    
    // Change color based on strength
    if (strength <= 25) {
        strengthBar.style.backgroundColor = '#ef4444';
    } else if (strength <= 50) {
        strengthBar.style.backgroundColor = '#f59e0b';
    } else if (strength <= 75) {
        strengthBar.style.backgroundColor = '#10b981';
    } else {
        strengthBar.style.backgroundColor = '#10b981';
    }
});

// Password confirmation validation
document.getElementById('uPassword').addEventListener('input', function() {
    const password = document.getElementById('uPassword').value;
    const confirmPassword = this.value;
    
    if (password !== confirmPassword) {
        this.setCustomValidity('Passwords do not match');
    } else {
        this.setCustomValidity('');
    }
});
</script>
<%@ include file="Footer.jsp" %>
</body>
</html>