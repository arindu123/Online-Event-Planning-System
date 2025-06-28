<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>







    <meta charset="UTF-8">
     <link rel="icon" href="images/logo (3).png">
    <title>ZennEvent | Rating</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
       body {
	    font-family: Arial, sans-serif;
	    background-color: #f5f5f5;
	    margin: 0;
	    padding: 0; /* Changed from 20px to 0 */
	}

       .top-bar {
		    display: flex;
		    justify-content: flex-end; /* <-- Original: aligns button to the far right */
		    align-items: center;
		    height: 60px;
		    margin-bottom: 20px;
		    padding-right: 20px; /* ✅ Add this to move the button slightly toward center */
		}

		h1 {
   			 margin-left: 15px; /* ✅ You can tweak this pixel value */
		}
		

        .edit-button {
            background-color: #4a76b5;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size: 14px;
        }

        .edit-button:hover {
            background-color: #0056b3;
        }

        .ratings-container {
		    display: grid;
		    grid-template-columns: repeat(2, 1fr);
		    gap: 20px;
		    padding: 0 10px; /* Optional: slight side padding */
		}

      
       
        .rating-card {
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            padding: 20px;
            transition: transform 0.2s;
        }

        .rating-card:hover {
            transform: translateY(-5px);
        }

        .rating-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .user-email {
            font-weight: bold;
            color: #333;
        }

        .rating-value {
            background-color: #4a99b5;
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 14px;
        }

        .feedback {
            margin: 10px 0;
            color: #555;
        }

        .rating-footer {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
            color: #777;
        }
    </style>
</head>
<body>

 <%@ include file="Header.jsp" %>

<c:if test="${not empty sessionScope.message}">
    <script>alert('${sessionScope.message}');</script>
    <c:remove var="message" scope="session"/>
</c:if>
<c:if test="${not empty sessionScope.error}">
    <script>alert('${sessionScope.error}');</script>
    <c:remove var="error" scope="session"/>
</c:if>

	<div style="padding: 0 10px;">
    <div class="top-bar">
    
    	
    	<form action="ReqUpdateServlet" method="post">
        <button type="submit" class="edit-button" name="rNew" value="rNew">Add Ratings</button>
        </form>
    </div>

    <h1>All Ratings</h1>

    <div class="ratings-container">
        <c:choose>
            <c:when test="${not empty raList}">
                <c:forEach var="rate" items="${raList}">
                    <div class="rating-card">
                        <div class="rating-header">
                            <div class="user-email">${rate.uEmail}</div> 
                            <div class="rating-value">${rate.rValue} ★</div>
                        </div>
                        <div class="feedback">
                            ${rate.rText}
                        </div>
                        <div class="rating-footer">
                            <div class="date">
                                ${rate.rDate}
                            </div>
                            <div class="device">${rate.rDevice}</div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <p>No ratings found.</p>
            </c:otherwise>
        </c:choose>
    </div>
    </div>
    <br><br>
	 <%@ include file="Footer.jsp" %>
</body>
</html>
