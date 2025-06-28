<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
     <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | Update & Delete Rating</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 0;
        }

        main {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 140px); /* Header + Footer height estimated */
            padding: 20px 10px;
        }

        .container {
            background-color: #fff;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input[type="number"], textarea, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 8px;
        }

        .btn-group {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }

        .btn-group button {
            width: 48%;
            padding: 10px;
            background-color: #4a76b5;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
        }

        .btn-group .delete {
            background-color: #dc3545;
        }

        .btn-group .delete:hover {
            background-color: #c82333;
        }

        .btn-group .update:hover {
            background-color: #0056b3;
        }

        hr {
            margin: 30px 0;
            border: 0;
            border-top: 1px solid #e0e0e0;
        }

        @media (max-width: 600px) {
            .container {
                width: 90%;
            }

            .btn-group button {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
 <%@ include file="Header.jsp" %>
<c:if test="${not empty successMessage}">
    <script>
        alert("${successMessage}");
    </script>
</c:if>
<main>
    <div class="container">
        <h2>Update Rating</h2>

        <c:forEach var="rating" items="${myRaList}" varStatus="status">
            <form action="UpdateRateServlet" method="post" id="feedbackForm${status.index}">
                <input type="hidden" name="rId" value="${rating.rId}" />

                <label for="rating${status.index}">Rating (1-5):</label>
                <input type="number" id="rating${status.index}" name="rating" value="${rating.rValue}" required min="1" max="5" />

                <label for="feedback${status.index}">Feedback:</label>
                <textarea id="feedback${status.index}" name="feedback" rows="4" required>${rating.rText}</textarea>

                <label for="device${status.index}">Device Used:</label>
                <select id="device${status.index}" name="device" required>
                    <option value="">--Select Device--</option>
                    <option value="Mobile" <c:if test="${rating.rDevice == 'Mobile'}">selected</c:if>>Mobile</option>
                    <option value="Desktop" <c:if test="${rating.rDevice == 'Desktop'}">selected</c:if>>Desktop</option>
                    <option value="Tablet" <c:if test="${rating.rDevice == 'Tablet'}">selected</c:if>>Tablet</option>
                </select>

                <div class="btn-group">
                    <button type="submit" name="action" value="update" class="update">Update</button>
                    <button type="submit" name="action" value="delete" class="delete">Delete</button>
                </div>
            </form>
            <hr />
        </c:forEach>
    </div>
</main>

 <%@ include file="Footer.jsp" %>

<script>
    document.querySelectorAll('form[id^="feedbackForm"]').forEach(form => {
        form.addEventListener('submit', function(e) {
            const ratingInput = form.querySelector('input[name="rating"]');
            const ratingValue = parseInt(ratingInput.value.trim(), 10);

            if (isNaN(ratingValue) || ratingValue < 1 || ratingValue > 5) {
                e.preventDefault();
                alert('Please enter a valid rating between 1 and 5.');
                ratingInput.focus();
            }
        });
    });
</script>

</body>
</html>
