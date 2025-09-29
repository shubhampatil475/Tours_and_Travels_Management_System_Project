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
<style ><%@include file="css/Admin_Package_List.css"%></style>
</head>
<body>

<div class="whitebox"><br>
<div class="box1">
<h2>Manage Package list</h2>
</div>
<table border="1">
<thead>
	<tr style="height: 50px;">
	 
		<th>Package Name</th> 
		<th>Duration</th>
		<th>Amount</th> 
		<th>Servises1</th> 
		<th>Servises2</th> 
		<th>Servises3</th>  
		<th>Hotel Name1</th>
		<th>Hotel Name2</th>
		<th>Hotel Name3</th> 
		<th>Edit package<th> 
	</tr>
</thead>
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
  <form action="Admin_Package_List" method="post">
  
  <input type="hidden" value="<%=rs.getString("addid") %>" name="addid">
	<tr style="height: 50px;">
	 
	     <td><%=rs.getString("Package_Name") %></td>
	     <td><%=rs.getString("Duration") %></td>
	     <td><%=rs.getString("Amount") %></td>
	     <td><%=rs.getString("Servises1") %></td>
	     <td><%=rs.getString("Servises2") %></td>
	     <td><%=rs.getString("Servises3") %></td>
	     <td><%=rs.getString("Hotels_Name1") %></td>
	     <td><%=rs.getString("Hotels_Name2") %></td>
	     <td><%=rs.getString("Hotels_Name3") %></td>
         <td> <input  class="btn2" type="submit" value="Delete" name="submit"> </td> 
      </tr> 
    	<%
  }
      	%>
      	</form>
</table>
</div>

</body>
</html>