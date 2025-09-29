<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/forgot_password.css"%></style>

</head>
<body>
<form action="forgot_password" method="post">

<div class="main">
    <h2>Forgot Password</h2>
    <p>Enter your email address below to reset your password.</p>

        <label>Email:</label>
        <input type="email" id="email" name="email" required name="email">

        <button type="submit" name="submit">Reset Password</button>
        <button type="submit" name="submit">Back</button>
        
</div>

</form>
</body>
</html>