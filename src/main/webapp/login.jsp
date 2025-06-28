<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
     <link rel="icon" href="images/logo (3).png">
    <title>Login | ZennEvent</title>
    
    <%
    String success = request.getParameter("success");
    String loginRequired = request.getParameter("loginRequired");

    if ("true".equals(success)) {
%>
    <script>
        alert("Account created successfully. Please log in.");
    </script>
<%
    } else if ("true".equals(loginRequired)) {
%>
    <script>
        alert("Please login first.");
    </script>
<%}
%>
       <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');

        :root {
            --primary-color: #4a76b5;
            --secondary-color: #ffffff;
            --text-color: #333333;
            --light-gray: #f8fafc;
            --border-color: #e2e8f0;
            --input-focus: #e8f0fe;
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
            height: calc(100vh - 5px);
            padding: 0 20px;
        }

        .login-wrapper {
            display: flex;
            background-color: white;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.08);
            overflow: hidden;
            max-width: 900px;
            width: 100%;
            margin: 20px;
        }

        .login-image {
            flex: 1;
            background: url('images/loginImg.jpg') no-repeat center center;
            background-size: cover;
            min-height: 550px;
            position: relative;
        }
        
        .login-image::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(rgba(74, 118, 181, 0.1), rgba(74, 118, 181, 0.3));
        }

        .login-form-container {
            flex: 1;
            padding: 50px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-header {
            margin-bottom: 30px;
        }

        .login-header h1 {
            font-size: 28px;
            font-weight: 600;
            margin-bottom: 10px;
            color: var(--primary-color);
            text-align: center;
        }

        .login-header p {
            font-size: 16px;
            color: #64748b;
            text-align: center;
            margin-bottom: 10px;
        }

        .login-form {
            width: 100%;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .login-form label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            font-size: 15px;
            color: #4b5563;
        }

        .login-form input {
            width: 100%;
            padding: 14px 16px;
            border: 1px solid var(--border-color);
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
            background-color: #f9fafb;
        }

        .login-form input:focus {
            outline: none;
            border-color: var(--primary-color);
            background-color: var(--input-focus);
            box-shadow: 0 0 0 3px rgba(74, 118, 181, 0.1);
        }

        .remember-me {
            display: flex;
            align-items: center;
            margin-bottom: 24px;
            font-size: 14px;
        }

        .remember-me input {
            width: auto;
            margin-right: 8px;
        }

        .login-btn {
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
            transition: background-color 0.3s ease;
        }

        .login-btn:hover {
            background-color: #3b5f92; /* Darker blue on hover */
        }

        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            color: #94a3b8;
            font-size: 14px;
            margin: 24px 0;
        }

        .divider::before,
        .divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: #e2e8f0;
            margin: 0 10px;
        }

        .signup-link {
            text-align: center;
            font-size: 15px;
            color: #64748b;
            margin-top: 10px;
        }

        .signup-link a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .signup-link a:hover {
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

        @media (max-width: 768px) {
            .login-wrapper {
                flex-direction: column;
            }
            
            .login-image {
                min-height: 200px;
            }
            
            .login-form-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
	 <%@ include file="Header.jsp" %>
  
 <div class="main-content">
    <div class="login-wrapper">
        <div class="login-image"></div>

        <div class="login-form-container">
            <div class="login-header">
                <h1>Welcome to ZennEvent</h1>
                <p>Sign in to continue to your account</p>
                <%
                    String error = (String) request.getAttribute("errorMessage");
                    if (error != null) {
                %>
                    <div class="error-message"><%= error %></div>
                <%
                    }
                %>
            </div>
            <form class="login-form" action="UserLoginServlet" method="post">
                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="uEmail" name="uEmail" placeholder="alex.jordan@gmail.com" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="uPassword" name="uPassword" placeholder="Enter your password" required>
                </div>

                <div class="remember-me">
                    <input type="checkbox" id="remember" name="remember" >
                    <label for="remember">Remember sign in details</label>
                </div>

                <button type="submit" class="login-btn">Log In</button>
            </form>

            <div class="divider">or</div>

            <div class="signup-link">
                Don't have an account? <a href="createAccount.jsp">Sign up</a>
            </div>
        </div>
    </div>
</div>
    
    <%@ include file="Footer.jsp" %>
</body>
</html>