<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | Update Payment Information</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3f37c9;
            --success-color: #4cc9f0;
            --danger-color: #f72585;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --border-radius: 8px;
            --box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f7f7f9;
            color: var(--dark-color);
            padding: 2rem;
            line-height: 1.6;
        }
		
		 .page-content {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 80px);
            padding: 40px 20px;
            background: linear-gradient(135deg, rgba(59, 89, 152, 0.1) 0%, rgba(30, 136, 229, 0.1) 100%);
        }
		
        .container {
            max-width: 800px;
            margin: 0 auto;
        }

        header {
            margin-bottom: 2rem;
        }

        h2 {
            color: var(--primary-color);
            font-size: 2rem;
            margin-bottom: 1rem;
            position: relative;
            padding-bottom: 0.5rem;
        }

        h2::after {
            content: '';
            position: absolute;
            left: 0;
            bottom: 0;
            height: 3px;
            width: 60px;
            background-color: var(--primary-color);
        }

        .card {
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            overflow: hidden;
            padding: 2rem;
        }

        .form-header {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
        }

        .form-header i {
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-right: 1rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: #495057;
        }

        .form-control {
            width: 100%;
            padding: 0.75rem 1rem;
            font-size: 1rem;
            border: 1px solid #ced4da;
            border-radius: var(--border-radius);
            transition: var(--transition);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(67, 97, 238, 0.25);
        }

        .form-control::placeholder {
            color: #adb5bd;
        }

        .input-icon {
            position: relative;
        }

        .input-icon i {
            position: absolute;
            left: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }

        .input-icon input {
            padding-left: 2.75rem;
        }

        .card-icons {
            display: flex;
            gap: 0.5rem;
            margin-bottom: 0.5rem;
        }

        .card-icons i {
            font-size: 1.75rem;
            opacity: 0.5;
            transition: var(--transition);
        }

        .card-icons i.active {
            opacity: 1;
        }

        .row {
            display: flex;
            flex-wrap: wrap;
            margin: 0 -0.75rem;
        }

        .col {
            flex: 1;
            padding: 0 0.75rem;
        }

        .btn {
            display: inline-block;
            padding: 0.75rem 1.5rem;
            border-radius: var(--border-radius);
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
            border: none;
            cursor: pointer;
            font-size: 1rem;
            text-align: center;
        }

        .btn-primary {
            background-color: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
        }

        .btn-block {
            display: block;
            width: 100%;
        }

        .text-muted {
            color: #6c757d;
            font-size: 0.875rem;
        }

        .form-hint {
            font-size: 0.75rem;
            color: #6c757d;
            margin-top: 0.25rem;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .row {
                flex-direction: column;
            }
            
            .col {
                margin-bottom: 1rem;
            }
        }
    </style>
</head>
<body>
<%@ include file="Header.jsp" %>

    <%
    String id = request.getParameter("id");
    String paymentMethod = request.getParameter("paymentMethod");
    String nameOnCard = request.getParameter("nameOnCard");	
    String creditCardNumber = request.getParameter("creditCardNumber");
    String expMonth = request.getParameter("expMonth");
    String expYear = request.getParameter("expYear");
    String cvv = request.getParameter("cvv");
    %>
    
    <div class="container">
        <header>
            <h2>Update Payment Information</h2>
        </header>
        
        <div class="card">
            <div class="form-header">
                <i class="fas fa-credit-card"></i>
                <div>
                    <h3>Payment Details</h3>
                    <p class="text-muted">Update your payment method information</p>
                </div>
            </div>
            
            <form action="PaymentUpdateServlet" method="post" id="payment-form">
                <input type="hidden" name="id" value="<%=id%>">
                
                <div class="form-group">
                    <label for="payment-method">Payment Method</label>
                    <div class="card-icons">
                        <i class="fab fa-cc-visa" id="visa-icon"></i>
                        <i class="fab fa-paypal" id="paypal-icon"></i>
                        <i class="fab fa-cc-mastercard" id="mastercard-icon"></i>
                    </div>
                    <select name="paymentMethod" id="payment-method" class="form-control" required>
                        <option value="" disabled>Select a payment method</option>
                        <option value="Visa" <%=paymentMethod.equals("Visa") ? "selected" : ""%>>Visa</option>
                        <option value="PayPal" <%=paymentMethod.equals("PayPal") ? "selected" : ""%>>PayPal</option>
                        <option value="MasterCard" <%=paymentMethod.equals("MasterCard") ? "selected" : ""%>>MasterCard</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="name">Name on Card</label>
                    <div class="input-icon">
                        <i class="fas fa-user"></i>
                        <input type="text" name="nameOnCard" id="name" class="form-control" placeholder="Mr. John Deo" value="<%=nameOnCard%>" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="card-number">Credit Card Number</label>
                    <div class="input-icon">
                        <i class="fas fa-credit-card"></i>
                        <input type="tel" name="creditCardNumber" id="card-number" class="form-control" placeholder="1111-2222-3333-4444" maxlength="19" value="<%=creditCardNumber%>" required>
                    </div>
                    <div class="form-hint">Format: XXXX-XXXX-XXXX-XXXX</div>
                </div>
                
                <div class="row">
                    <div class="col">
                        <div class="form-group">
                            <label for="exp-month">Expiration Month</label>
                            <div class="input-icon">
                                <i class="fas fa-calendar-alt"></i>
                                <input type="text" name="expMonth" id="exp-month" class="form-control" placeholder="January" value="<%=expMonth%>" required>
                            </div>
                        </div>
                    </div>
                    <div class="col">
                        <div class="form-group">
                            <label for="exp-year">Expiration Year</label>
                            <div class="input-icon">
                                <i class="fas fa-calendar"></i>
                                <input type="number" name="expYear" id="exp-year" class="form-control" placeholder="2025" maxlength="4" value="<%=expYear%>" required>
                            </div>
                        </div>
                    </div>
                    <div class="col">
                        <div class="form-group">
                            <label for="cvv">CVV</label>
                            <div class="input-icon">
                                <i class="fas fa-lock"></i>
                                <input type="number" name="cvv" id="cvv" class="form-control" placeholder="123" maxlength="4" value="<%=cvv%>" required>
                            </div>
                            <div class="form-hint">3-4 digits on back of card</div>
                        </div>
                    </div>
                </div>
                
                <button type="submit" class="btn btn-primary btn-block">Update Payment Information</button>
            </form>
        </div>
    </div>

    <script>
        // Simple script to highlight the selected payment method icon
        document.addEventListener('DOMContentLoaded', function() {
            const paymentMethod = document.getElementById('payment-method');
            const visaIcon = document.getElementById('visa-icon');
            const paypalIcon = document.getElementById('paypal-icon');
            const mastercardIcon = document.getElementById('mastercard-icon');
            
            // Set initial state based on selected value
            updateCardIcons(paymentMethod.value);
            
            // Update on change
            paymentMethod.addEventListener('change', function() {
                updateCardIcons(this.value);
            });
            
            function updateCardIcons(method) {
                // Reset all icons
                visaIcon.classList.remove('active');
                paypalIcon.classList.remove('active');
                mastercardIcon.classList.remove('active');
                
                // Activate selected icon
                if(method === 'Visa') {
                    visaIcon.classList.add('active');
                } else if(method === 'PayPal') {
                    paypalIcon.classList.add('active');
                } else if(method === 'MasterCard') {
                    mastercardIcon.classList.add('active');
                }
            }
            
            // Format credit card number with dashes
            const cardNumberInput = document.getElementById('card-number');
            cardNumberInput.addEventListener('input', function(e) {
                let value = e.target.value.replace(/\D/g, '');
                if (value.length > 0) {
                    value = value.match(new RegExp('.{1,4}', 'g')).join('-');
                }
                e.target.value = value;
            });
        });
    </script>
    
     <%@ include file="Footer.jsp" %>
    
</body>
 
</html>