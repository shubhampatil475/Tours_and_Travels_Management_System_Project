<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<style ><%@include file="user_navbar.jsp"%></style>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/Feedback_Page.css"%></style>
 <script type="text/javascript" src="css/validation.js"></script>

<title>Insert title here</title>
</head>
<body>
<form action="Feedback_Page" method="post">

<div class="whitebox">
<div class="box2">
        <h2>Feedback Page</h2>
</div><br>
        
            <label>Your Name:</label>
            <input type="text" id="name" name="Your_Name"  onkeypress="return isString(event)">

            <label>Your Email:</label>
            <input type="email" id="email" name="Your_Email">

            <label>Feedback:</label>
            <textarea id="feedback"  rows="4" name="Feedback"  onkeypress="return isString(event)"></textarea>

            <input type="submit" class="button" value="Save Feedback" name="submit">
</div>



</form>
</body>
</html>