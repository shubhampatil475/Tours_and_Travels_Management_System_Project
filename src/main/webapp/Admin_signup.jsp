<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>


    <!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/Admin_signup.css"%></style>
<style ><%@include file="css/user_navbar.css"%></style>
 <script type="text/javascript" src="css/validation.js"></script>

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
<form action="Admin_signup" method="post">
<div class="whitebox">
<br>
<h2>Admin signup</h2>


<div class="row">
   <div class="col-sm-6">
       <h3>Username</h3>
       <input type="text" class="textbox" name="username"  onkeypress="return isString(event)">
</div>
<div class="col-sm-6">
     <h3>Address</h3>
             <input type="text" class="textbox" name="address">
</div>
</div>

<div class="row">
   <div class="col-sm-6">
   <h3>Contact No</h3>      
        <input type="text" class="textbox" name="contact_no" onkeypress="return isNumber(event)" maxlength="10">
</div>
<div class="col-sm-6">
<h3>Email ID</h3>
              <input type="email" class="textbox" name="email_id">
</div>
</div>
<div class="row">
    <div class=col-sm-6>
    <h3>Birth Date</h3> 
    <input type="date" class="textbox" name="Birth_Date">
 </div>
 <div class="col-sm-6">
 <h3>Gender</h3>
 <input type="radio" value="Male" name="Gender"> Male
  <input type="radio" value="Female" name="Gender"> Female
  <input type="radio" value="Other" name="Gender"> Other
  </div>
  </div>
  
  <div class="row">
   <div class="col-sm-6">
   <h3>Password</h3>      
        <input type="password" class="textbox" name="Password">
</div>
<div class="col-sm-6">
<h3>Confirm Password</h3>
              <input type="password" class="textbox" name="Confirm_Password">
</div>
</div>
  <div class="row">
  <div class="col-sm-6">
  <input type="Submit" value="SIGNUP" class="button" name="submit">
</div>
<div class="col-sm-6">
     <input type="Submit" value="BACK" class="button1" name="submit">
  </div>
  </div>
  
  
  </div>
   <br>
</form>
</body>
</html>