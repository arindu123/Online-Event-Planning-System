<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="icon" href="images/logo (3).png">
  <title>Customize and Book Your Event</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <style>
    /* Header Styles */
    :root {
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
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    @media (max-width: 768px) {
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

    /* Form Styles */
    :root {
        --primary: #4a76b5; /* Blue from your design */
        --primary-hover: #3b5f92; /* Darker blue for hover */
        --secondary: #64748b; /* Secondary text color */
        --background: #f8fafc; /* Light background */
        --container-bg: #fff;
        --input-bg: #f9fafb;
        --shadow: 0 15px 30px rgba(0, 0, 0, 0.08);
        --border-radius: 16px;
        --input-radius: 10px;
        --input-border: #e2e8f0;
        --budget-bg: #e8f0fe; /* Light blue background */
        --budget-border: #c5d7f2;
        --budget-color: #2c4a7c;
        --accent: #6366f1; /* Purple accent */
    }
    
    body {
        font-family: 'Inter', sans-serif;
        background: var(--background);
        margin: 0;
        padding: 0;
        color: #333333;
        line-height: 1.6;
    }
    
    .container {
        max-width: 700px;
        margin: 40px auto;
        background: var(--container-bg);
        padding: 2.5rem;
        box-shadow: var(--shadow);
        border-radius: var(--border-radius);
    }
    
    .form-header {
        text-align: center;
        margin-bottom: 2.5rem;
    }
    
    .form-header h2 {
        font-size: 28px;
        font-weight: 600;
        color: var(--primary);
        margin-bottom: 0.5rem;
    }
    
    .form-header p {
        color: var(--secondary);
        font-size: 16px;
    }
    
    .form-section {
        margin-bottom: 2rem;
        padding-bottom: 2rem;
        border-bottom: 1px solid var(--input-border);
    }
    
    .form-section:last-child {
        border-bottom: none;
    }
    
    .section-title {
        font-size: 18px;
        font-weight: 600;
        margin-bottom: 1.5rem;
        color: #333;
        display: flex;
        align-items: center;
    }
    
    .section-title span {
        display: inline-flex;
        justify-content: center;
        align-items: center;
        width: 28px;
        height: 28px;
        background-color: var(--primary);
        color: white;
        border-radius: 50%;
        margin-right: 10px;
        font-size: 14px;
    }
    
    label {
        font-weight: 500;
        margin: 1rem 0 0.5rem;
        display: block;
        font-size: 15px;
        color: #4b5563;
    }
    
    input[type="text"],
    input[type="number"],
    input[type="date"],
    input[type="time"],
    select,
    textarea {
        width: 100%;
        padding: 0.875rem 1rem;
        margin-top: 0.3rem;
        border-radius: var(--input-radius);
        border: 1px solid var(--input-border);
        font-size: 15px;
        box-sizing: border-box;
        background-color: var(--input-bg);
        transition: all 0.3s ease;
        font-family: 'Inter', sans-serif;
    }
    
    input:focus,
    select:focus,
    textarea:focus {
        outline: none;
        border-color: var(--primary);
        box-shadow: 0 0 0 3px rgba(74, 118, 181, 0.1);
    }
    
    .time-wrapper {
        display: flex;
        gap: 1rem;
        margin-bottom: 1rem;
    }
    
    .time-group {
        flex: 1;
    }
    
    .checkbox-group {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
        gap: 1rem;
        margin-top: 0.8rem;
    }
    
    .checkbox-item {
        background-color: var(--input-bg);
        border: 1px solid var(--input-border);
        padding: 12px 16px;
        border-radius: var(--input-radius);
        transition: all 0.2s ease;
        cursor: pointer;
    }
    
    .checkbox-item:hover {
        border-color: var(--primary);
        background-color: rgba(74, 118, 181, 0.05);
    }
    
    .checkbox-item.selected {
        border-color: var(--primary);
        background-color: rgba(74, 118, 181, 0.1);
    }
    
    .checkbox-item label {
        font-weight: normal;
        display: flex;
        align-items: center;
        margin: 0;
        cursor: pointer;
    }
    
    .checkbox-item input {
        margin-right: 0.75rem;
        cursor: pointer;
    }
    
    .checkbox-item .cost {
        margin-left: auto;
        font-weight: 500;
        color: var(--primary);
    }
    
    textarea {
        height: 100px;
        resize: vertical;
    }
    
    #budget-display {
        margin-top: 2rem;
        padding: 1.25rem;
        background: var(--budget-bg);
        border: 1px solid var(--budget-border);
        border-radius: var(--input-radius);
        font-size: 1.2rem;
        color: var(--budget-color);
        font-weight: 600;
        text-align: center;
        display: flex;
        flex-direction: column;
        gap: 0.5rem;
    }
    
    #budget-display .budget-label {
        font-size: 1rem;
        font-weight: 500;
        color: var(--budget-color);
        opacity: 0.8;
    }
    
    #budget-display .total {
        font-size: 1.75rem;
        color: var(--primary);
    }
    
    button {
        width: 100%;
        padding: 1rem;
        background: var(--primary);
        color: #fff;
        border: none;
        font-size: 1.1rem;
        font-weight: 600;
        margin-top: 2rem;
        border-radius: var(--input-radius);
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 6px rgba(74, 118, 181, 0.1);
    }
    
    button:hover {
        background: var(--primary-hover);
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(74, 118, 181, 0.15);
    }
    
    button:active {
        transform: translateY(0);
    }
    
    .progress-indicator {
        display: flex;
        justify-content: space-between;
        margin-bottom: 2rem;
        position: relative;
    }
    
    .progress-indicator::before {
        content: '';
        position: absolute;
        top: 14px;
        left: 0;
        width: 100%;
        height: 2px;
        background-color: var(--input-border);
        z-index: 1;
    }
    
    .progress-step {
        display: flex;
        flex-direction: column;
        align-items: center;
        position: relative;
        z-index: 2;
    }
    
    .step-circle {
        width: 30px;
        height: 30px;
        border-radius: 50%;
        background-color: white;
        display: flex;
        justify-content: center;
        align-items: center;
        border: 2px solid var(--primary);
        margin-bottom: 8px;
        font-weight: bold;
        color: var(--primary);
    }
    
    .step-circle.active {
        background-color: var(--primary);
        color: white;
    }
    
    .step-label {
        font-size: 13px;
        color: var(--secondary);
        font-weight: 500;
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
    /* Responsive adjustments */
    @media (max-width: 768px) {
        .container {
            width: 95%;
            padding: 1.5rem;
            margin: 20px auto;
        }
        
        .time-wrapper {
            flex-direction: column;
            gap: 0.5rem;
        }
        
        .checkbox-group {
            grid-template-columns: 1fr;
        }
        
        .progress-indicator {
            display: none;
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
  <main>
    <section class="container" aria-label="Event Booking Form">
        <div class="form-header">
            <h2>Customize and Book Your Event</h2>
            <p>Fill in the details below to create your perfect event</p>
        </div>
        
        <form action="BookingInsertServlet" method="POST" autocomplete="off">
            <div class="form-section">
                <div class="section-title"><span>1</span>Event Details</div>
                
                <label for="eventType">Event Type</label>
                <select name="type" id="eventType" required>
                    <option value="">-- Select Event Type --</option>
                    <option value="Wedding">Wedding</option>
                    <option value="Birthday">Birthday</option>
                    <option value="Conference">Conference</option>
                    <option value="Party">Party</option>
                </select>

                <label for="eventDate">Event Date</label>
                <input type="date" id="eventDate" name="date" required>

                <div class="time-wrapper">
                    <div class="time-group">
                        <label for="startTime">Start Time</label>
                        <input type="time" id="startTime" name="startTime" min="08:00" max="17:00" required>
                    </div>
                    <div class="time-group">
                        <label for="endTime">End Time</label>
                        <input type="time" id="endTime" name="endTime" min="08:00" max="17:00" required>
                    </div>
                </div>
            </div>
            
            <div class="form-section">
                <div class="section-title"><span>2</span>Venue & Attendees</div>
                
                <label for="venue">Venue</label>
                <select name="venue" id="venue" required>
                    <option value="">-- Select Venue --</option>
                    <option value="Grand Hall" data-cost="20000">Grand Hall (Rs.20,000)</option>
                    <option value="Beach Resort" data-cost="30000">Beach Resort (Rs.30,000)</option>
                    <option value="City Banquet" data-cost="15000">City Banquet (Rs.15,000)</option>
                    <option value="Open Garden" data-cost="25000">Open Garden (Rs.25,000)</option>
                </select>

                <label for="attendees">How many Attendees are you expecting?</label>
                <input type="number" id="attendees" name="attendees" min="1" required>
            </div>
            
            <div class="form-section">
                <div class="section-title"><span>3</span>Optional Services</div>
                
                <div class="checkbox-group" id="services-container">
                    <div class="checkbox-item" data-service="Catering">
                        <label>
                            <input type="checkbox" name="optinal" value="Catering" data-cost="5000"> 
                            Catering
                            <span class="cost">₹5,000</span>
                        </label>
                    </div>
                    <div class="checkbox-item" data-service="Decoration">
                        <label>
                            <input type="checkbox" name="optinal" value="Decoration" data-cost="3000"> 
                            Decoration
                            <span class="cost">₹3,000</span>
                        </label>
                    </div>
                    <div class="checkbox-item" data-service="Photography">
                        <label>
                            <input type="checkbox" name="optinal" value="Photography" data-cost="4000"> 
                            Photography
                            <span class="cost">₹4,000</span>
                        </label>
                    </div>
                    <div class="checkbox-item" data-service="Music Band">
                        <label>
                            <input type="checkbox" name="optinal" value="Music Band" data-cost="3500"> 
                            Music Band
                            <span class="cost">₹3,500</span>
                        </label>
                    </div>
                </div>
            </div>
            
            <div class="form-section">
                <div class="section-title"><span>4</span>Additional Information</div>
                
                <label for="notes">Special Requests / Notes</label>
                <textarea id="notes" name="notes" placeholder="e.g., Need a red-themed decoration, vegetarian food only..."></textarea>
            </div>

            <div id="budget-display">
                <div class="budget-label">Calculate advance payment</div>
                <div class="total">₹<span id="totalCost">0</span></div>
            </div>

            <input type="hidden" id="hiddenTotalCost" name="totalCost">
            
            	

            <button type="submit">Book Event</button>
            
            <div class="view-link">
                <p>If you've already customize an event, you can <a href="custemergetall">view them here</a>.</p>
            </div>
        </form>
    </section>
  </main>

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

      // Modern JS for budget calculation
      const venueSelect = document.getElementById('venue');
      const serviceCheckboxes = document.querySelectorAll('input[name="optinal"]');
      const totalCostSpan = document.getElementById('totalCost');
      const hiddenTotalCostInput = document.getElementById('hiddenTotalCost');
      const checkboxItems = document.querySelectorAll('.checkbox-item');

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

      // Toggle selected class on checkbox items
      const toggleSelectedClass = () => {
          checkboxItems.forEach(item => {
              const checkbox = item.querySelector('input[type="checkbox"]');
              if (checkbox.checked) {
                  item.classList.add('selected');
              } else {
                  item.classList.remove('selected');
              }
          });
      };

      // Initial calculation
      updateTotalCost();

      // Event listeners
      venueSelect.addEventListener('change', updateTotalCost);
      
      // Add click event to the checkbox items
      checkboxItems.forEach(item => {
          item.addEventListener('click', (e) => {
              const checkbox = item.querySelector('input[type="checkbox"]');
              
              // Don't toggle if clicking directly on the checkbox
              if (e.target !== checkbox) {
                  checkbox.checked = !checkbox.checked;
              }
              
              toggleSelectedClass();
              updateTotalCost();
          });
      });
      
      // Also listen for direct checkbox changes
      serviceCheckboxes.forEach(cb => {
          cb.addEventListener('change', () => {
              toggleSelectedClass();
              updateTotalCost();
          });
      });
      
      // Format date input to have a minimum of today
      const dateInput = document.getElementById('eventDate');
      const today = new Date();
      const formattedDate = today.toISOString().split('T')[0];
      dateInput.setAttribute('min', formattedDate);
      
      // Add validation for end time being after start time
      const startTimeInput = document.getElementById('startTime');
      const endTimeInput = document.getElementById('endTime');
      
      endTimeInput.addEventListener('change', () => {
          if (startTimeInput.value && endTimeInput.value && startTimeInput.value >= endTimeInput.value) {
              alert('End time must be after start time');
              endTimeInput.value = '';
          }
      });
      
      startTimeInput.addEventListener('change', () => {
          if (startTimeInput.value && endTimeInput.value && startTimeInput.value >= endTimeInput.value) {
              endTimeInput.value = '';
          }
      });
  });
  
  
  </script>
    <%@ include file="Footer.jsp" %>
</body>
</html>