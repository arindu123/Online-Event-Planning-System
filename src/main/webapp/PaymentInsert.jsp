<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | Payment Form</title>
    <style>
        :root {
            --primary: #4a76b5;
            --primary-light: #6990c9;
            --primary-dark: #3a5d92;
            --white: #ffffff;
            --gray-light: #f5f7fa;
            --gray: #e0e6ed;
            --text: #333;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: var(--gray-light);
            color: var(--text);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            padding: 0;
            margin: 0;
        }
        
        .container {
            width: 100%;
            max-width: 700px;
            background: var(--white);
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(74, 118, 181, 0.15);
            overflow: hidden;
        }
        
        .form-header {
            background-color: var(--primary);
            padding: 15px 30px;
            color: var(--white);
        }
        
        .form-header p {
            font-size: 24px;
            opacity: 0.9;
        }
        
        #payment-form {
            padding: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-size: 18px;
            font-weight: 500;
            color: var(--text);
        }
        
        input, select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid var(--gray);
            border-radius: 6px;
            font-size: 15px;
            transition: all 0.3s ease;
        }
        
        input:focus, select:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(74, 118, 181, 0.15);
        }
        
        input::placeholder {
            color: #aaa;
        }
        
        .row {
            display: flex;
            gap: 15px;
        }
        
        .col {
            flex: 1;
        }
        
        button {
            width: 100%;
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 14px;
            border-radius: 6px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-top: 10px;
        }
        
        button:hover {
            background-color: var(--primary-dark);
        }
        
        .card-icon {
            position: absolute;
            right: 15px;
            top: 12px;
            color: #aaa;
        }
        
        .input-container {
            position: relative;
        }
        
        /* Card type icons */
        .card-type-icons {
            display: flex;
            gap: 8px;
            margin-top: 5px;
        }
        
        .card-type-icon {
            opacity: 0.5;
            transition: opacity 0.3s;
        }
        
        .active {
            opacity: 1;
        }
    </style>
</head>

<body>
 
 <%@ include file="Header.jsp" %>

    <div style="display: flex; justify-content: center; align-items: center; padding: 20px; flex-grow: 1;">
        <div class="container">
        <div class="form-header">
            <p>Payment Details</p>
            <p>Complete your purchase securely</p>
        </div>
        
        <form action="PaymentInsertServlet" method="post" id="payment-form">
            <div class="form-group">
                <label for="payment-method">Payment Method</label>
                <select name="paymentMethod" id="payment-method" placeholder= "Select a payment method" required>
                    <option value="" disabled selected>Select a payment method</option>
                    <option value="Visa">Visa</option>
                    <option value="PayPal">PayPal</option>
                    <option value="MasterCard">MasterCard</option>
                </select>
            </div>
            
            <div class="form-group">
                <label for="name">Name on Card</label>
                <input type="text" name="nameOnCard" id="name" placeholder="Mr. John Deo" required>
            </div>
            
            <div class="form-group">
                <label for="card-number">Credit Card Number</label>
                <div class="input-container">
                    <input type="tel" name="creditCardNumber" id="card-number" placeholder="1111-2222-3333-4444" maxlength="19" required>
                </div>
            </div>
            
            <div class="row">
                <div class="col form-group">
                    <label for="exp-month">Expiration Month</label>
                    <select name="expMonth" id="exp-month" required>
                        <option value="" disabled selected>Select Month</option>
                        <option value="January">January</option>
                        <option value="February">February</option>
                        <option value="March">March</option>
                        <option value="April">April</option>
                        <option value="May">May</option>
                        <option value="June">June</option>
                        <option value="July">July</option>
                        <option value="August">August</option>
                        <option value="September">September</option>
                        <option value="October">October</option>
                        <option value="November">November</option>
                        <option value="December">December</option>
                    </select>
                </div>
                
                <div class="col form-group">
                    <label for="exp-year">Expiration Year</label>
                    <input type="txt" name="expYear" id="exp-year" placeholder="2025" maxlength="4" required>
                </div>
            </div>
            
            <div class="form-group">
                <label for="cvv">CVV</label>
                <input type="txt" name="cvv" id="cvv" placeholder="123" maxlength="4" required>
            </div>
            
            <button type="submit">Complete Payment</button>
        </form>
    </div>
    </div>
    
    <script>
        // Format credit card number with spaces
        document.getElementById('card-number').addEventListener('input', function(e) {
            let value = e.target.value.replace(/\s+/g, '').replace(/[^0-9]/gi, '');
            let formattedValue = '';
            
            for (let i = 0; i < value.length; i++) {
                if (i > 0 && i % 4 === 0) {
                    formattedValue += ' ';
                }
                formattedValue += value[i];
            }
            
            e.target.value = formattedValue;
        });
    </script>
    
    <%@ include file="Footer.jsp" %>
</body>
</html>