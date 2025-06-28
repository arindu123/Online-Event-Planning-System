<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rating Feedback Form</title>
    <style>
      
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f9fa;
            margin: 0;
            padding: 0;
        }

        /* Layout wrapper */
        main {
			    display: flex;
			    justify-content: center;
			    align-items: center;
			    min-height: calc(100vh - 140px); /* Adjusted for both header and footer */
			    padding: 10px 20px;
			    margin: 0;
			}


        /* Main container for the form */
        .container {
            background-color: #fff;
            padding: 20px 30px;
            border-radius: 15px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 500px;
        }

        /* Heading */
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #343a40;
        }

        /* Form layout */
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        label {
            font-weight: 600;
            color: #495057;
        }

        input[type="number"],
        select,
        textarea {
            padding: 10px;
            border: 1px solid #ced4da;
            border-radius: 5px;
            font-size: 16px;
            resize: vertical;
        }

        button {
            padding: 10px 20px;
            background-color: #4a76b5;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background-color:#31578b;
        }

        /* Responsive */
        @media (max-width: 600px) {
            .container {
                width: 90%;
            }
            textarea,
            button {
                font-size: 14px;
            }
        }
    </style>
</head>
<body>
<%@ include file="Header.jsp" %>
<!-- Show success message alert if available -->
<c:if test="${not empty successMessage}">
    <script>
        alert("${successMessage}");
    </script>
</c:if>


 

<!-- Main form section -->
<main>
    <div class="container">
        <h2>Feedback Form</h2>
        <form action="AddRatingServlet" method="post" id="feedbackForm">
            <label for="rating">Enter Rating (1-5):</label>
            <input type="number" id="rating" name="rating" required>

            <label for="feedback">Your Feedback:</label>
            <textarea id="feedback" name="feedback" rows="4" required></textarea>

            <label for="device">Choose Device:</label>
            <select id="device" name="device" required>
                <option value="">--Select Device--</option>
                <option value="Mobile">Mobile</option>
                <option value="Desktop">Desktop</option>
                <option value="Tablet">Tablet</option>
            </select>

            <button type="submit" name="submit">Submit</button>
        </form>
    </div>
</main>

<!-- Include footer -->
 <%@ include file="Footer.jsp" %>

<!-- Client-side validation -->
<script>
    document.getElementById('feedbackForm').addEventListener('submit', function(e) {
        const ratingInput = document.getElementById('rating');
        const ratingValue = ratingInput.value.trim();

        if (!/^[1-5]$/.test(ratingValue)) {
            e.preventDefault();
            alert('Please enter a valid integer rating between 1 and 5.');
            ratingInput.focus();
        }
    });
</script>

</body>
</html>
