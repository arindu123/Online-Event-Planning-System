<!DOCTYPE html>
<html>
<head>
    <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | Add Event Package</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #3b5998;
            --primary-light: #4b71c5;
            --primary-dark: #2a4174;
            --accent-color: #1e88e5;
            --light-gray: #f7f9fc;
            --text-dark: #2d3748;
            --text-light: #64748b;
            --white: #ffffff;
            --shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
            --hover-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f3f6fc;
            color: var(--text-dark);
        }

        .page-content {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 80px);
            padding: 40px 20px;
            background: linear-gradient(135deg, rgba(59, 89, 152, 0.1) 0%, rgba(30, 136, 229, 0.1) 100%);
        }

        .form-container {
            background-color: var(--white);
            border-radius: 16px;
            box-shadow: var(--shadow);
            width: 90%;
            max-width: 550px;
            padding: 40px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .form-container:hover {
            box-shadow: var(--hover-shadow);
            transform: translateY(-5px);
        }

        .form-container::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 8px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }

        h2 {
            color: var(--primary-color);
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .form-subtitle {
            color: var(--text-light);
            font-size: 14px;
        }

        .form {
            display: grid;
            gap: 20px;
        }

        .form-group {
            position: relative;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: var(--text-dark);
            font-weight: 600;
            font-size: 14px;
        }

        .input-icon {
            position: relative;
        }

        .input-icon i {
            position: absolute;
            top: 50%;
            left: 15px;
            transform: translateY(-50%);
            color: var(--text-light);
        }

        input[type="text"],
        input[type="month"],
        input[type="number"] {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            background-color: var(--light-gray);
            color: var(--text-dark);
            font-size: 15px;
            transition: all 0.3s ease;
        }

        input:focus {
            outline: none;
            border-color: var(--accent-color);
            box-shadow: 0 0 0 3px rgba(30, 136, 229, 0.1);
        }

        input::placeholder {
            color: #a0aec0;
        }

        .submit-btn {
            margin-top: 10px;
            width: 100%;
            padding: 14px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            border: none;
            color: white;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 10px rgba(30, 136, 229, 0.2);
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(30, 136, 229, 0.3);
        }

        .divider {
            text-align: center;
            color: var(--text-light);
            margin: 25px 0;
            position: relative;
            font-size: 14px;
        }

        .divider::before, .divider::after {
            content: "";
            position: absolute;
            top: 50%;
            width: 42%;
            height: 1px;
            background-color: #e2e8f0;
        }

        .divider::before {
            left: 0;
        }

        .divider::after {
            right: 0;
        }

        .view-link {
            margin-top: 15px;
            text-align: center;
            color: var(--text-light);
            font-size: 14px;
        }

        .view-link a {
            color: var(--accent-color);
            font-weight: 600;
            text-decoration: none;
            transition: color 0.2s ease;
        }

        .view-link a:hover {
            color: var(--primary-color);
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
            border-left: 4px solid #ef4444;
        }

        @media (max-width: 768px) {
            .form-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <%@ include file="Header.jsp" %>

    <div class="page-content">
        <div class="form-container">
            <div class="form-header">
                <h2>Add Event Package</h2>
                <p class="form-subtitle">Create a new package for your customers</p>
            </div>

            <% String error = (String) request.getAttribute("errorMessage");
               if (error != null) { %>
                <div class="error-message">
                    <%= error %>
                </div>
            <% } %>

            <form class="form" action="AddPackageServlet" method="post" autocomplete="off">
                <div class="form-group">
                    <label for="eventType">Event Type</label>
                    <div class="input-icon">
                        <i class="fas fa-calendar-alt"></i>
                        <input type="text" id="eventType" name="eventType" placeholder="Wedding, Birthday Party, Conference..." required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="packageName">Package Name</label>
                    <div class="input-icon">
                        <i class="fas fa-tag"></i>
                        <input type="text" id="packageName" name="packageName" placeholder="Valentine's Special, Christmas Offer..." required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="month">Select Month</label>
                    <div class="input-icon">
                        <i class="fas fa-calendar"></i>
                        <input type="month" id="month" name="month" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="seats">Available Seats</label>
                    <div class="input-icon">
                        <i class="fas fa-chair"></i>
                        <input type="number" id="seats" name="seats" min="1" placeholder="Number of available seats" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="price">Price</label>
                    <div class="input-icon">
                        <i class="fas fa-dollar-sign"></i>
                        <input type="number" id="price" name="price" min="0" step="0.01" placeholder="Package price" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="venue">Venue</label>
                    <div class="input-icon">
                        <i class="fas fa-map-marker-alt"></i>
                        <input type="text" id="venue" name="venue" placeholder="Event location" required>
                    </div>
                </div>

                <button type="submit" class="submit-btn">Add Package</button>
            </form>

            <div class="divider">or</div>

            <div class="view-link">
                <p>If you've already added packages, you can <a href="ViewPackagesServlet">view them here</a>.</p>
            </div>
        </div>
    </div>
    
     <%@ include file="Footer.jsp" %>
</body>
</html>