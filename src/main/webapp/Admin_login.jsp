	<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>


<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/Admin_login.css"%></style>
<style ><%@include file="css/user_navbar.css"%></style>

  <meta charset="UTF-8">
   <title>Admin Login </title>

</head>
<body>  
<div class="navbar">
		<div class="navbar">
		<li><img src="images/logo.png" class="img"></li>
		</div>
		<div class="menu">
			<ul>
				<li><a href="Main_homepage.jsp">Home</a></li>
				<li><a href="Admin_login.jsp">Admin</a></li>
				<li><a href="user_login.jsp">User </a></li>

			</ul>
		</div>
		</div>
	<form action="Admin_login" method="post"> 
	       <div class="boxdiv">
		       <h2>LOGIN ...</h2>
		       <br><br>
		       <label class="lableclass">Username</label> <br>
		       <input type="text" class="textbox" name="Username"><br><br>
		       
		       <label class="lableclass">Password</label> <br>
		       <input type="password" class="textbox" name="Password"><br><br>
		       
		        <input type="submit" value="LOGIN" class="buttonclass" name="submit"><br><br>
		        <input type="submit" value="SIGNUP" class="buttonclass2" name="submit"><br><br>
				<li><a href="forgot_password.jsp" class="demo">Forgot password? </a></li>
		        
		        
		        <br> <br> 
	       </div>
	       <br>
	</form>
</body>
</html>