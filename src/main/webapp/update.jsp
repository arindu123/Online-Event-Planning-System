<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="images/logo (3).png">
    <title>Event Booking System</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary: #4a6fa5;
            --primary-dark: #345d96;
            --secondary: #6c757d;
            --success: #28a745;
            --light: #f8f9fa;
            --dark: #343a40;
            --white: #ffffff;
            --shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --radius: 8px;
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
            background-color: #f5f7fa;
            color: #333;
            line-height: 1.6;
            padding: 0;
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        
        
        /* Event booking container */
        .main-container {
            flex: 1;
        }
        
        .container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        .event-header {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            padding: 2rem 0;
            text-align: center;
            margin-bottom: 2rem;
            box-shadow: var(--shadow);
        }
        
        .event-header h1 {
            font-size: 2.5rem;
            margin-bottom: 0.5rem;
        }
        
        .event-header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }
        
        .card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 2rem;
            margin-bottom: 2rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--dark);
        }
        
        input, select, textarea {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid #ddd;
            border-radius: var(--radius);
            font-size: 1rem;
            transition: border-color 0.3s, box-shadow 0.3s;
        }
        
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(74, 111, 165, 0.2);
        }
        
        input[type="date"], input[type="time"] {
            cursor: pointer;
        }
        
        .time-wrapper {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }
        
        .time-group {
            flex: 1;
        }
        
        .checkbox-group {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 1rem;
            margin-top: 0.5rem;
        }
        
        .checkbox-item {
            display: flex;
            align-items: center;
            padding: 0.75rem;
            border: 1px solid #eee;
            border-radius: var(--radius);
            transition: all 0.3s;
        }
        
        .checkbox-item:hover {
            background-color: #f9f9f9;
        }
        
        .checkbox-item input[type="checkbox"] {
            width: auto;
            margin-right: 10px;
        }
        
        textarea {
            min-height: 120px;
            resize: vertical;
        }
        
        #budget-display {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            padding: 1rem;
            border-radius: var(--radius);
            font-size: 1.25rem;
            text-align: center;
            margin: 1.5rem 0;
            font-weight: 600;
        }
        
        button {
            background: var(--primary);
            color: white;
            border: none;
            padding: 1rem 1.5rem;
            font-size: 1.1rem;
            font-weight: 600;
            border-radius: var(--radius);
            cursor: pointer;
            width: 100%;
            transition: background-color 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }
        
        button:hover {
            background: var(--primary-dark);
        }
        
        .readonly-field {
            background-color: #f5f7fa;
            color: var(--secondary);
        }
        
        .section-title {
            font-size: 1.5rem;
            color: var(--primary);
            margin-bottom: 1.5rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid var(--primary);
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
        
        @media (max-width: 768px) {
            .container {
                padding: 1rem;
            }
            
            .checkbox-group {
                grid-template-columns: 1fr;
            }
            
            .time-wrapper {
                flex-direction: column;
                gap: 1rem;
            }
            
            nav ul {
                display: none;
                flex-direction: column;
                position: absolute;
                top: 80px;
                left: 0;
                width: 100%;
                background-color: white;
                padding: 20px;
                box-shadow: 0 5px 10px rgba(0, 0, 0, 0.1);
                z-index: 101;
            }
            
            nav ul.active {
                display: flex;
            }
            
            nav ul li {
                margin: 10px 0;
            }
            
            .mobile-menu-btn {
                display: block;
            }
        }
        
        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }
    </style>
</head>
<body>
 <%@ include file="Header.jsp" %>
   

    <div class="main-container">
        <div class="event-header">
            <div class="container">
                <h1><i class="fas fa-calendar-check"></i> Event Booking System</h1>
                <p>Update your event details below</p>
            </div>
        </div>

        <div class="container">
            <div class="card">
                <% 
                    String id = request.getParameter("id");
                    String type = request.getParameter("type");
                    String date = request.getParameter("date");
                    String venue = request.getParameter("venue");
                    String optinal = request.getParameter("optinal");
                    String notes = request.getParameter("notes");
                    String attendees = request.getParameter("attendees");
                    String totalCost = request.getParameter("totalCost");
                    String startTime = request.getParameter("startTime");
                    String endTime = request.getParameter("endTime");
                %>

                <form action="BookingUpdateServlet" method="POST" autocomplete="off">
                    <h2 class="section-title"><i class="fas fa-info-circle"></i> Booking Information</h2>
                    
                    <div class="form-group">
                        <label for="id"><i class="fas fa-hashtag"></i> Booking ID</label>
                        <input type="text" id="id" name="id" value="<%=id%>" class="readonly-field" readonly>
                    </div>
                    
                    <h2 class="section-title"><i class="fas fa-calendar-day"></i> Event Details</h2>
                    
                    <div class="form-group">
                        <label for="eventType"><i class="fas fa-glass-cheers"></i> Event Type</label>
                        <select name="type" id="eventType" required>
                            <option value="">-- Select Event Type --</option>
                            <option value="Wedding" <%= "Wedding".equals(type) ? "selected" : "" %>>Wedding</option>
                            <option value="Birthday" <%= "Birthday".equals(type) ? "selected" : "" %>>Birthday</option>
                            <option value="Conference" <%= "Conference".equals(type) ? "selected" : "" %>>Conference</option>
                            <option value="Party" <%= "Party".equals(type) ? "selected" : "" %>>Party</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="eventDate"><i class="fas fa-calendar-alt"></i> Event Date</label>
                        <input type="date" id="eventDate" name="date" value="<%=date%>" required>
                    </div>

                    <div class="time-wrapper">
                        <div class="time-group">
                            <label for="startTime"><i class="fas fa-hourglass-start"></i> Start Time</label>
                            <input type="time" id="startTime" name="startTime" min="08:00" max="17:00" value="<%=startTime%>" required>
                        </div>
                        <div class="time-group">
                            <label for="endTime"><i class="fas fa-hourglass-end"></i> End Time</label>
                            <input type="time" id="endTime" name="endTime" min="08:00" max="17:00" value="<%=endTime%>" required>
                        </div>
                    </div>

                    <h2 class="section-title"><i class="fas fa-map-marker-alt"></i> Venue & Capacity</h2>
                    
                    <div class="form-group">
                        <label for="venue"><i class="fas fa-building"></i> Venue</label>
                        <select name="venue" id="venue" required>
                            <option value="">-- Select Venue --</option>
                            <option value="Grand Hall" data-cost="20000" <%= "Grand Hall".equals(venue) ? "selected" : "" %>>Grand Hall (₹20,000)</option>
                            <option value="Beach Resort" data-cost="30000" <%= "Beach Resort".equals(venue) ? "selected" : "" %>>Beach Resort (₹30,000)</option>
                            <option value="City Banquet" data-cost="15000" <%= "City Banquet".equals(venue) ? "selected" : "" %>>City Banquet (₹15,000)</option>
                            <option value="Open Garden" data-cost="25000" <%= "Open Garden".equals(venue) ? "selected" : "" %>>Open Garden (₹25,000)</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="attendees"><i class="fas fa-users"></i> Expected Attendees</label>
                        <input type="number" id="attendees" name="attendees" min="1" value="<%=attendees%>" required>
                    </div>

                    <h2 class="section-title"><i class="fas fa-concierge-bell"></i> Additional Services</h2>
                    
                    <div class="form-group">
                        <label><i class="fas fa-plus-circle"></i> Optional Services</label>
                        <div class="checkbox-group">
                            <div class="checkbox-item">
                                <input type="checkbox" id="catering" name="optinal" value="Catering" data-cost="5000" <%= optinal != null && optinal.contains("Catering") ? "checked" : "" %>>
                                <label for="catering">Catering (₹5,000)</label>
                            </div>
                            <div class="checkbox-item">
                                <input type="checkbox" id="decoration" name="optinal" value="Decoration" data-cost="3000" <%= optinal != null && optinal.contains("Decoration") ? "checked" : "" %>>
                                <label for="decoration">Decoration (₹3,000)</label>
                            </div>
                            <div class="checkbox-item">
                                <input type="checkbox" id="photography" name="optinal" value="Photography" data-cost="4000" <%= optinal != null && optinal.contains("Photography") ? "checked" : "" %>>
                                <label for="photography">Photography (₹4,000)</label>
                            </div>
                            <div class="checkbox-item">
                                <input type="checkbox" id="music" name="optinal" value="Music Band" data-cost="3500" <%= optinal != null && optinal.contains("Music Band") ? "checked" : "" %>>
                                <label for="music">Music Band (₹3,500)</label>
                            </div>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="notes"><i class="fas fa-comment-alt"></i> Special Requests / Notes</label>
                        <textarea id="notes" name="notes" placeholder="e.g., Need a red-themed decoration, vegetarian food only..."><%= notes != null ? notes : "" %></textarea>
                    </div>

                    <div id="budget-display">
                        <i class="fas fa-money-bill-wave"></i> Total Estimated Budget: ₹<span id="totalCost">0</span>
                    </div>

                    <input type="hidden" id="hiddenTotalCost" name="totalCost" value="<%=totalCost%>">

                    <button type="submit"><i class="fas fa-check-circle"></i> Update Booking</button>
                </form>
            </div>
        </div>
    </div>

    <!-- Back to top button -->
    <a href="#" class="back-to-top">
        <i class="fas fa-arrow-up"></i>
    </a>

  

    <script>
        // Modern JS for budget calculation
        const venueSelect = document.getElementById('venue');
        const serviceCheckboxes = document.querySelectorAll('input[type="checkbox"][name="optinal"]');
        const totalCostSpan = document.getElementById('totalCost');
        const hiddenTotalCostInput = document.getElementById('hiddenTotalCost');

        // Function to get venue cost from data attribute
        const getVenueCost = () => {
            const selectedOption = venueSelect.options[venueSelect.selectedIndex];
            return selectedOption && selectedOption.dataset.cost ? parseInt(selectedOption.dataset.cost) : 0;
        };

        // Function to sum selected services
        const getServicesCost = () => {
            return Array.from(serviceCheckboxes)
                .filter(cb => cb.checked)
                .reduce((sum, cb) => sum + parseInt(cb.dataset.cost), 0);
        };

        // Update total cost in UI and hidden input
        const updateTotalCost = () => {
            const total = getVenueCost() + getServicesCost();
            totalCostSpan.textContent = total.toLocaleString('en-IN');
            hiddenTotalCostInput.value = total;
        };

        // Initial calculation
        updateTotalCost();

        // Event listeners
        venueSelect.addEventListener('change', updateTotalCost);
        serviceCheckboxes.forEach(cb => cb.addEventListener('change', updateTotalCost));

        // Fix for pre-selected values
        window.addEventListener('DOMContentLoaded', () => {
            // Set event type
            if ('<%=type%>' !== 'null' && '<%=type%>' !== '') {
                document.getElementById('eventType').value = '<%=type%>';
            }
            
            // Set venue
            if ('<%=venue%>' !== 'null' && '<%=venue%>' !== '') {
                document.getElementById('venue').value = '<%=venue%>';
            }
            
            // Initial calculation after setting values
            updateTotalCost();
            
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
        });
    </script>
     <%@ include file="Footer.jsp" %>
</body>
</html>