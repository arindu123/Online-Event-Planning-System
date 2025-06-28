<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="images/logo (3).png">
    <title>User Profile | ZennEvent</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <c:if test="${status == 'success'}">
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                const toast = document.createElement('div');
                toast.className = 'toast toast-success';
                toast.innerHTML = '<i class="fas fa-check-circle"></i> Profile updated successfully!';
                document.body.appendChild(toast);
                
                setTimeout(() => {
                    toast.classList.add('show');
                }, 100);
                
                setTimeout(() => {
                    toast.classList.remove('show');
                    setTimeout(() => {
                        document.body.removeChild(toast);
                    }, 300);
                }, 3000);
            });
        </script>
    </c:if>

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap');

        :root {
            --primary-color: #7F5AF0;
            --primary-light: #9E86F7;
            --primary-dark: #6B4ADA;
            --primary-gradient: linear-gradient(135deg, #7F5AF0, #5038BC);
            --secondary-color: #2CB67D;
            --secondary-light: #41D695;
            --secondary-hover: #29A370;
            --text-color: #16161A;
            --text-secondary: #72757E;
            --bg-color: #F8F9FB;
            --card-bg: #FFFFFF;
            --border-color: #E1E5EB;
            --danger-color: #FF5470;
            --danger-hover: #FF3355;
            --input-bg: #F3F4F8;
            --input-focus: #FFFFFF;
            --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.05);
            --shadow-md: 0 8px 16px rgba(0, 0, 0, 0.07);
            --shadow-lg: 0 12px 24px rgba(0, 0, 0, 0.08);
            --shadow-button: 0 4px 12px rgba(127, 90, 240, 0.25);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Outfit', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
            min-height: 100vh;
            line-height: 1.6;
        }

        .toast {
            position: fixed;
            top: 24px;
            right: 24px;
            padding: 16px 24px;
            border-radius: 12px;
            background-color: white;
            color: var(--text-color);
            box-shadow: var(--shadow-md);
            display: flex;
            align-items: center;
            z-index: 1000;
            transform: translateX(120%);
            transition: transform 0.3s ease;
            font-weight: 500;
        }

        .toast.show {
            transform: translateX(0);
        }

        .toast-success {
            border-left: 4px solid var(--secondary-color);
        }

        .toast i {
            margin-right: 12px;
            font-size: 18px;
            color: var(--secondary-color);
        }

        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
        }

        .dashboard-header {
            margin-bottom: 30px;
        }

        .dashboard-title {
            font-size: 32px;
            font-weight: 700;
            color: var(--text-color);
            margin-bottom: 8px;
        }

        .dashboard-subtitle {
            color: var(--text-secondary);
            font-size: 16px;
            font-weight: 400;
        }

        .dashboard-layout {
            display: grid;
            grid-template-columns: 1fr 3fr;
            gap: 30px;
        }

        .sidebar {
            background-color: var(--card-bg);
            border-radius: 16px;
            padding: 30px;
            box-shadow: var(--shadow-md);
            height: fit-content;
        }

        .user-info {
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            padding-bottom: 24px;
            border-bottom: 1px solid var(--border-color);
            margin-bottom: 24px;
        }

        .user-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: var(--primary-gradient);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 40px;
            font-weight: 600;
            margin-bottom: 16px;
        }

        .user-name {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 4px;
        }

        .user-email {
            color: var(--text-secondary);
            font-size: 14px;
        }

        .nav-menu {
            list-style: none;
        }

        .nav-item {
            margin-bottom: 8px;
        }

        .nav-link {
            display: flex;
            align-items: center;
            padding: 12px 16px;
            border-radius: 10px;
            color: var(--text-color);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.2s ease;
        }

        .nav-link:hover {
            background-color: var(--input-bg);
        }

        .nav-link.active {
            background-color: var(--primary-light);
            color: white;
        }

        .nav-link i {
            margin-right: 12px;
            width: 20px;
            text-align: center;
        }

        .content-area {
            background-color: var(--card-bg);
            border-radius: 16px;
            box-shadow: var(--shadow-md);
            overflow: hidden;
        }

        .content-header {
            padding: 30px;
            background-color: var(--card-bg);
            border-bottom: 1px solid var(--border-color);
        }

        .content-title {
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--text-color);
        }

        .content-subtitle {
            color: var(--text-secondary);
            font-size: 15px;
        }

        .profile-form {
            padding: 30px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-field {
            margin-bottom: 20px;
        }

        .full-width {
            grid-column: span 2;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            font-size: 14px;
            color: var(--text-color);
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-secondary);
        }

        .form-input {
            width: 100%;
            padding: 14px 16px 14px 45px;
            border: 1px solid var(--border-color);
            border-radius: 12px;
            font-size: 15px;
            transition: all 0.25s ease;
            background-color: var(--input-bg);
            color: var(--text-color);
            font-family: inherit;
        }

        .form-input:focus {
            outline: none;
            border-color: var(--primary-color);
            background-color: var(--input-focus);
            box-shadow: 0 0 0 4px rgba(127, 90, 240, 0.15);
        }

        .action-bar {
            padding: 24px 30px;
            background-color: var(--input-bg);
            border-top: 1px solid var(--border-color);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .btn {
            padding: 14px 24px;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.25s ease;
            font-family: inherit;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-primary {
            background: var(--primary-gradient);
            color: white;
            box-shadow: var(--shadow-button);
        }

        .btn-primary:hover {
            background: linear-gradient(135deg, var(--primary-light), var(--primary-dark));
            transform: translateY(-2px);
        }

        .btn-primary:active {
            transform: translateY(0);
        }

        .btn-danger {
            background-color: transparent;
            color: var(--danger-color);
            border: 1px solid var(--danger-color);
        }

        .btn-danger:hover {
            background-color: rgba(255, 84, 112, 0.1);
            color: var(--danger-hover);
        }

        .btn-icon {
            width: 42px;
            height: 42px;
            padding: 0;
            border-radius: 10px;
        }

        @media (max-width: 992px) {
            .dashboard-layout {
                grid-template-columns: 1fr;
            }
            
            .sidebar {
                padding: 20px;
            }
            
            .user-info {
                flex-direction: row;
                text-align: left;
                padding-bottom: 20px;
                margin-bottom: 20px;
            }
            
            .user-avatar {
                width: 60px;
                height: 60px;
                font-size: 24px;
                margin-bottom: 0;
                margin-right: 16px;
            }
            
            .nav-menu {
                display: flex;
                flex-wrap: wrap;
                gap: 10px;
            }
            
            .nav-item {
                margin-bottom: 0;
            }
        }

        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .full-width {
                grid-column: auto;
            }
            
            .action-bar {
                flex-direction: column;
                gap: 16px;
            }
            
            .btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <%@ include file="Header.jsp" %>

    <div class="dashboard-container">
        <div class="dashboard-header">
            <h1 class="dashboard-title">Account Settings</h1>
            <p class="dashboard-subtitle">Manage your profile information and account preferences</p>
        </div>

        <div class="dashboard-layout">
            <div class="sidebar">
                <c:forEach var="user" items="${u1}" begin="0" end="0">
                    <div class="user-info">
                        <div class="user-avatar">
                            
                        </div>
                        <div>
                            <h3 class="user-name">${user.uName}</h3>
                            <p class="user-email">${user.uEmail}</p>
                        </div>
                    </div>
                </c:forEach>

                <ul class="nav-menu">
                    <li class="nav-item">
                        <a href="#" class="nav-link active">
                            <i class="fas fa-user"></i> Profile
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="fas fa-bell"></i> Notifications
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="fas fa-ticket-alt"></i> My Events
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="fas fa-shield-alt"></i> Security
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="#" class="nav-link">
                            <i class="fas fa-cog"></i> Settings
                        </a>
                    </li>
                </ul>
            </div>

            <div class="content-area">
                <div class="content-header">
                    <h2 class="content-title">Personal Information</h2>
                    <p class="content-subtitle">Update your personal details and contact information</p>
                </div>

                <c:forEach var="user" items="${u1}">
                    <form action="UserProfileServlet" method="post" class="profile-form">
                        <input type="hidden" name="id" value="${user.uId}">
                        
                        <div class="form-grid">
                            <div class="form-field">
                                <label for="name" class="form-label">Full Name</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-user input-icon"></i>
                                    <input type="text" id="name" name="name" value="${user.uName}" class="form-input" required>
                                </div>
                            </div>

                            <div class="form-field">
                                <label for="email" class="form-label">Email Address</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-envelope input-icon"></i>
                                    <input type="email" id="email" name="email" value="${user.uEmail}" class="form-input" required>
                                </div>
                            </div>

                            <div class="form-field">
                                <label for="phone" class="form-label">Phone Number</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-phone input-icon"></i>
                                    <input type="tel" id="phone" name="phone" value="${user.uPhone}" class="form-input" required>
                                </div>
                            </div>

                            <div class="form-field">
                                <label for="password" class="form-label">Password</label>
                                <div class="input-wrapper">
                                    <i class="fa-solid fa-lock input-icon"></i>
                                    <input type="password" id="password" name="password" value="${user.uPassword}" class="form-input" required>
                                </div>
                            </div>
                        </div>

                        <div class="action-bar">
                            <button type="submit" name="action" value="delete" class="btn btn-danger">
                                <i class="fa-solid fa-trash"></i> Delete Account
                            </button>
                            <button type="submit" name="action" value="update" class="btn btn-primary">
                                <i class="fa-solid fa-save"></i> Save Changes
                            </button>
                        </div>
                    </form>
                </c:forEach>
            </div>
        </div>
    </div>

    <%@ include file="Footer.jsp" %>
</body>
</html>