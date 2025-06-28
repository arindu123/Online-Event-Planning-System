<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Submission Failed</title>
<style>
    .container {
        max-width: 800px;
        margin: 0 auto;
        padding: 20px;
        text-align: center;
    }
    h1 {
        color: #d9534f;
    }
    a {
        color: #337ab7;
        text-decoration: none;
    }
    a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<%@ include file="Header.jsp" %>
    <div class="container">
        <h1>Submission Failed</h1>
        <p>Invalid credit card number. Credit card numbers must contain exactly 16 digits.</p>
        <p>Please <a href="insert.jsp">try again</a> or contact support.</p>
    </div>
    <%@ include file="Footer.jsp" %>
    
</body>
</html>