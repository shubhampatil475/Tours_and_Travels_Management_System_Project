	<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/user_navbar.css"%></style>
 <style ><%@include file="css/user_signup.css"%></style>
 <script type="text/javascript" src="css/validation.js"></script>
</head>
<body>

<div class="navbar">
		<div class="logo">
        		<li><img src="images/logo.png " class="img"></li>
        
		</div>
		<div class="menu">
			<ul>
				<li><a href="Main_homepage.jsp">Home</a></li>
				<li><a href="Admin_login.jsp">Admin</a></li>
				<li><a href="user_login.jsp">User </a></li>

			</ul>
		</div>
		</div>
<form action="user_signup" method="post">
		
<div class="whitebox">
<h2>...Signup...</h2>
      <input type="text" class="textbox" placeholder="Username" name="username" onkeypress="return isString(event)">
      <input type="text" class="textbox" placeholder="Address" name="address"><br><br>
      <input type="text" class="textbox" placeholder="Phone No." name="pnoneno" onkeypress="return isNumber(event)" maxlength="10">
      <input type="email" class="textbox" placeholder="E-mail" name="email_id"><br><br>
      <input type="date" class="textbox" placeholder="Brith Date" name="date">
      <select class="textbox" name="gender">
        <option>Gender</option>
      <option>Male</option>
      <option>Female</option>
      <option>Other</option>      
      </select><br><br>
      <input type="password" class="textbox" placeholder="Password" name="pass">
      <input type="password" class="textbox" placeholder="Confirm Password" name="cpass"><br>
      
     
       <div class="row1">
       <div class="col-sm-6">
       <input type="submit" value="SIGNUP" class="button" style="background-color:green" name="submit" >
       </div>
        <div class="col-sm-6">
        <input type="submit" value="Login" class="button" name="submit" >
        </div>
          
     
       
       </div>     
</div>


<br>
</form>
</body>
</html>