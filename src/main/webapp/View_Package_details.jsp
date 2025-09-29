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
<title>Package_Details</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/View_Package_details.css"%></style>

</head>
<body>
	<%
Connection cn=null;


Class.forName("com.mysql.jdbc.Driver");
cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/tours_and_travels","root","root");
Statement st=cn.createStatement();


  String sql="select * from add_package where addid='"+session.getAttribute("addid")+"'";
  
  ResultSet rs=st.executeQuery(sql);
  while(rs.next())
  {
		

%>
<form action="View_Package_details" method="post">
<input type="hidden" value="<%=rs.getString("Package_Name") %>" name="Package_Name">
   <input type="hidden" value="<%=rs.getString("addid") %>" name="addid">
    <input type="hidden" value="<%=rs.getString("Amount") %>" name="Amount">
   <input type="hidden" value="<%=rs.getString("Duration") %>" name="Duration">
 

   <div>
    
   <img alt="" src="images/<%=rs.getString("image1") %>" class="img1" name="image2">
   <br>
   
   <div class=row>
   <div class="col-sm-10">
   
   <label class="lab"><%=rs.getString("Package_Name") %></label>
   <br>
   <label class="lab" style="color: cyan;">Price </label> <label class="lab1"><%=rs.getString("Amount") %></label>
   
   </div>
    <div class="col-sm-2"></div>
     <input type="submit" value="Book Now" class="button" name="submit">
   </div>
   
    <hr>
   <div class="box1">
      <br>
    <%="Everest Base Camp Heli Trek is unarguably one of the best aerial trek adventures that take place in Nepal. There is no other alternative and a better perspective to circumnavigate the iconic landmark than a Everest Base Camp Trek with Helicopter Return" %>
  <br>
   <br>
   </div>
    <hr>
    <div class="row">
    <div class=col-sm-4>
     <div class="box2" style="width:400px">
      <br>
    <h3>Hotels Name</h3><br>
        <label><%=rs.getString("Hotels_Name1") %></label><br><br>
          <label><%=rs.getString("Hotels_Name2") %></label><br><br>
            <label><%=rs.getString("Hotels_Name3") %></label><br><br>
              
    
      <br>
   <br>
   </div>
  
    </div>
     <div class=col-sm-8>
      <div class="box2">
      <br>
    <h3>Servises</h3><br>
      <label> <%=rs.getString("Servises1") %> </label><br><br>
   <label><%=rs.getString("Servises2") %></label><br><br>

   <label><%=rs.getString("Servises3") %></label><br><br>
            
    
      <br>
   <br>
   </div>
 
     </div>
     
    </div>
       <hr>
        <div class="photos">
        
        <div class=row>
        <div class="col-sm-6">
           <img alt="" src="images/<%=rs.getString("image2") %>" class="img2" name="image3">
        </div>
         <div class="col-sm-6">
           <img alt="" src="images/<%=rs.getString("image3") %>" class="img2" name="image4">
        </div>
        </div>
        
         <div class=row>
        <div class="col-sm-6">
           <img alt="" src="images/<%=rs.getString("image4") %>" class="img2" name="image5">
        </div>
         <div class="col-sm-6">
           <img alt="" src="images/<%=rs.getString("image5") %>" class="img2" name="image6">
        </div>
        </div>
        
        </div>
   
   </div>
   </form>
   <%
   }%>
   <br>

</body>
</html>