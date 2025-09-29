<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Connection" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <style ><%@include file="user_navbar.jsp"%></style>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<style ><%@include file="css/home_page.css"%></style>
</head>
<body>

<title>home page</title>
</head>
<body>
	
	<div class="body">
		<div class="heading"><br><br><br>
			<h1>Travel With Us</h1>
			<br>
			<p>Wish you a Happy and Comfortable Journey</p>
			<br>
			<br>
			<br>
			<a href="Contact_us.jsp">Contact Us </a>
		</div>
		
		
		
		 
		<%
				Connection cn=null;


				Class.forName("com.mysql.jdbc.Driver");
				cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/tours_and_travels","root","root");
				Statement st=cn.createStatement();
				
				
				  String sql="select * from add_package ";
				  
				  ResultSet rs=st.executeQuery(sql);
				  while(rs.next())
				  {
		

%>
<div class="tours">
<div class="col-sm-3">
	<form action="home_page" method="post">
	
  		<input type="hidden" value="<%=rs.getString("addid") %>" name="addid">
   		<input type="hidden" value="<%=rs.getString("Package_Name") %>" name="Package_Name">

		<div class="places">
			<h2><%=rs.getString("Package_Name") %></h2><br>
			<img src="images/<%=rs.getString("image1") %>" style="width: 300px; height: 250px; border-radius: 12px;">
			<br>
			<a><input type="submit" name="submit" value="Book Now" class="btn"> </a>
		</div>
			
			
				
	</form>
</div>
</div>
			<%} %>
		
 
</div>
</body>
</html>

























































