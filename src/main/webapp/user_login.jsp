<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style ><%@include file="css/user_login.css"%></style>
<style ><%@include file="css/user_navbar.css"%></style>

  <title>Login Form | Dan Aleko</title>
  <link rel="stylesheet" href="styles.css">
  <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>
</head>
<body>
<div class="navbar">
		<div class="navbar">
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
<form action="user_login" method="post">

   
<br><br>
  <div class="main">
      <h1>Login</h1>
      <div class="input-box">
        <input type="text" placeholder="Username" required name="username">
        <i class='bx bxs-user'></i>
      </div>
      <div class="input-box">
        <input type="password" placeholder="Password" required name="password">
        <i class='bx bxs-lock-alt' ></i>
      </div>
      <div class="remember-forgot">
        <label><input type="checkbox">Remember Me</label>
        <a href="#">Forgot Password</a>
      </div>
      <input type="submit" class="button" value="Login"name="submit">
      <div class="register-link">
        <p>Dont have an account? <a href="user_signup.jsp">Register</a></p>
      </div>
  </div>
  </form>
</body>
</html>

