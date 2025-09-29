<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.Connection" %>


<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <style><%@include file="Admin_navbar.jsp"%></style>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/Admin_Booking_List.css"%></style>
</head>
<body>
<div class="whitebox"><br>
<div class="box1">
<h2> Manage booking list</h2>
</div>
<table border="1">
<thead>
	<tr style="height: 50px;">
	    
	    <th>Passenger Name</th> 
		<th>address</th>
		<th>Adhar Id</th> 
		<th> date  	</th> 
		<th>email_id</th> 
		<th>package_name</th>  
		<th>total_days </th>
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


  String sql="select * from passenger_booking ";
  
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
  {
		

%>
<form action="Admin_Booking_List1" method="post">
<input type="hidden" value="<%=rs.getString("book_id") %>" name="book_id">
<input type="hidden" value="<%=rs.getString("user_id") %>" name="user_id">
<input type="hidden" value="<%=rs.getString("Passenger_Name") %>" name="Passenger_Name">
<input type="hidden" value="<%=rs.getString("email_id") %>" name="email_id">
<input type="hidden" value="<%=rs.getString("package_name") %>" name="package_name">
<input type="hidden" value="<%=rs.getString("contact") %>" name="contact">

	<tr style="height: 50px;">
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
               
      
        
         <td><input  class="btn2" type="submit" value="Confirm" name="submit">&nbsp;&nbsp;&nbsp;&nbsp;<input  class="btn2" type="submit" value="Cancel" name="submit" style="color: red">  </td> 
      </tr> 
      </form>
      	<%
  }
      	%>
      	
      	
</table>
</div>
</body>
</html>