<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
     <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | Payment</title>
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
        }

        header, footer {
            background-color: var(--primary-color);
            color: white;
            padding: 1rem 2rem;
        }

        h2 {
            color: white;
            font-size: 2rem;
            margin: 0;
        }

        .page-content {
            width: 100%;
            padding: 2rem;
        }

        .card {
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: var(--box-shadow);
            overflow: hidden;
            width: 100%;
        }

        .table-responsive {
            overflow-x: auto;
            width: 100%;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 1rem;
            text-align: left;
        }

        th {
            background-color: var(--primary-color);
            color: white;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 0.5px;
        }

        tr:nth-child(even) {
            background-color: #f2f5ff;
        }

        tr {
            transition: var(--transition);
        }

        tr:hover {
            background-color: #e9ecef;
        }

        .btn {
            display: inline-block;
            padding: 0.5rem 1rem;
            border-radius: var(--border-radius);
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
            border: none;
            cursor: pointer;
            margin-right: 0.5rem;
            font-size: 0.85rem;
        }

        .btn i {
            margin-right: 0.25rem;
        }

        .btn-primary {
            background-color: var(--primary-color);
            color: white;
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
        }

        .btn-danger {
            background-color: var(--danger-color);
            color: white;
        }

        .btn-danger:hover {
            opacity: 0.9;
        }

        .action-cell {
            display: flex;
            align-items: center;
        }

        .masked-number::before {
            content: '••••••••';
            margin-right: 4px;
        }

        .card-icon {
            margin-right: 0.5rem;
            font-size: 1.2rem;
        }

        @media (max-width: 768px) {
            th, td {
                padding: 0.75rem 0.5rem;
                font-size: 0.9rem;
            }

            .btn {
                padding: 0.4rem 0.75rem;
                font-size: 0.8rem;
            }
        }
    </style>
</head>
<body>

<%@ include file="Header.jsp" %>

<div class="page-content">
    <header>
        <h2>Payment Management</h2>
    </header>

    <div class="card">
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Payment Method</th>
                        <th>Name on Card</th>
                        <th>Credit Card Number</th>
                        <th>Expiration</th>
                        <th>CVV</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="payment" items="${allPayments}">
                        <tr>
                            <td>${payment.id}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${payment.paymentMethod == 'Visa'}">
                                        <i class="fab fa-cc-visa card-icon" style="color: #1a1f71;"></i>
                                    </c:when>
                                    <c:when test="${payment.paymentMethod == 'MasterCard'}">
                                        <i class="fab fa-cc-mastercard card-icon" style="color: #eb001b;"></i>
                                    </c:when>
                                    <c:when test="${payment.paymentMethod == 'American Express'}">
                                        <i class="fab fa-cc-amex card-icon" style="color: #2e77bc;"></i>
                                    </c:when>
                                    <c:when test="${payment.paymentMethod == 'Discover'}">
                                        <i class="fab fa-cc-discover card-icon" style="color: #ff6000;"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fas fa-credit-card card-icon"></i>
                                    </c:otherwise>
                                </c:choose>
                                ${payment.paymentMethod}
                            </td>
                            <td>${payment.nameOnCard}</td>
                            <td><span class="masked-number"></span>${payment.creditCardNumber.substring(Math.max(0, payment.creditCardNumber.length() - 4))}</td>
                            <td>${payment.expMonth}/${payment.expYear}</td>
                            <td>•••</td>
                            <td class="action-cell">
                                <a href="PaymentUpdate.jsp?id=${payment.id}&paymentMethod=${payment.paymentMethod}&nameOnCard=${payment.nameOnCard}&creditCardNumber=${payment.creditCardNumber}&expMonth=${payment.expMonth}&expYear=${payment.expYear}&cvv=${payment.cvv}" class="btn btn-primary">
                                    <i class="fas fa-edit"></i> Update
                                </a>
                                <form action="DeleteServlet" method="post" style="display: inline;">
                                    <input type="hidden" name="id" value="${payment.id}" />
                                    <button class="btn btn-danger"><i class="fas fa-trash-alt"></i> Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<%@ include file="Footer.jsp" %>

</body>
</html>
