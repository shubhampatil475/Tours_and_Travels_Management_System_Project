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
<title>User_Booking_List</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/Admin_Booking_List.css"%></style>
</head>
<body>

<div class="whitebox"><br>
<div class="box1">
<h2> View booking list</h2>
</div>
<table border="1">
<thead>
	<tr style="height: 50px;">
	    <th>sr no.</th>
		<th>Passenger Name</th> 
		<th>address</th>
		<th>Adhar Id</th> 
		<th> date  	</th> 
		<th>email id</th> 
		<th>package name</th>  
		<th>total days</th>
		<th>amount</th>
		<th>no of passenger</th>
	    <th>Total Amount</th>
	    <th>Action</th>
	    
		
	</tr>
</thead>
<%
Connection cn=null;


Class.forName("com.mysql.jdbc.Driver");
cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/tours_and_travels","root","root");
Statement st=cn.createStatement();


  String sql="select * from passenger_booking where user_id = '"+session.getAttribute("user_id")+"' ";
  
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
  {

	
%>

<form name="User_Booking_List" action="User_Booking_List" method="post">

	<input type="hidden" name="book_id"value="<%= rs.getString("book_id") %> ">
	<input type="hidden" name="Passenger_Name"value="<%= rs.getString("Passenger_Name") %> ">
	<input type="hidden" name="address"value="<%= rs.getString("address") %> ">
	<input type="hidden" name="Adhar_Id"value="<%= rs.getString("Adhar_Id") %> ">
	<input type="hidden" name="date"value="<%= rs.getString("date") %> ">
	<input type="hidden" name="email_id"value="<%= rs.getString("email_id") %> ">
	<input type="hidden" name="package_name"value="<%= rs.getString("package_name") %> ">
	<input type="hidden" name="total_days"value="<%= rs.getString("total_days") %> ">
	<input type="hidden" name="amount"value="<%= rs.getString("amount") %> ">
	<input type="hidden" name="no_of_pass"value="<%= rs.getString("no_of_pass") %> ">
	<input type="hidden" name="Total_Amount"value="<%= rs.getString("Total_Amount") %> ">
	<tr style="height: 50px;">
	     <td><%=rs.getString("book_id") %></td>
         <td><%=rs.getString("Passenger_Name") %></td>
         <td><%=rs.getString("address") %></td>
         <td><%=rs.getString("Adhar_Id") %></td>
         <td><%=rs.getString("date") %></td>
         <td><%=rs.getString("email_id") %></td>
         <td><%=rs.getString("package_name") %></td>
         <td><%=rs.getString("total_days") %></td>
         <td><%=rs.getString("amount") %></td>
         <td><%=rs.getString("no_of_pass") %></td>
         <td><%=rs.getString("Total_Amount") %></td>         
         <td><input class="btn1" type="submit" name="submit" value="Edit" > <input  class="btn2" type="submit" value="cancel" name="submit"> </td> 
      </tr>
</form>
       <%
  }
      	%>
</table>
</div>

</body>
</html>