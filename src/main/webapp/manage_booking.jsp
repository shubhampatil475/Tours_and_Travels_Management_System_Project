<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

    <style><%@include file="Admin_navbar.jsp"%></style>
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/manage_booking.css"%></style>

<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<form action="manage_booking" method="post">

  <div class="boxdiv">
  <div class=box1>
   <h2>Manage Booking</h2>
   </div>

<div class="row">
   <div class="col-sm-6">
       <h3>Username</h3>
        <input type="hidden" name="username" value="<%=session.getAttribute("Passenger_Name")%>" >
       <input type="text" class="textbox" name="" value="<%=session.getAttribute("Passenger_Name")%>" disabled="disabled">
</div>
<div class="col-sm-6">
     <h3>Contact</h3>
             <input type="hidden" name="contact" value="<%=session.getAttribute("contact")%>" >
             <input type="text" class="textbox" name="" value="<%=session.getAttribute("contact")%>" disabled="disabled">
</div>
</div>

<div class="row">
   <div class="col-sm-6">
   <h3> Email-Id</h3>    
         <input type="hidden" name="email_id" value="<%=session.getAttribute("email_id")%>" >  
        <input type="text" class="textbox" name="" value="<%=session.getAttribute("email_id")%>" disabled="disabled">
</div>
<div class="col-sm-6">
<h3> Package Name</h3>
              <input type="hidden" name="Package_Name" value="<%=session.getAttribute("package_name")%>" >  
              <input type="text" class="textbox" name="" value="<%=session.getAttribute("package_name")%>" disabled="disabled">
</div>
</div>
<div class="row">
    <div class=col-sm-6>
    <h3>Date</h3> 
    <input type="date" class="textbox" name="date">
 </div>
 <div class="col-sm-6">
 <h3>Time</h3>
   <input type="time" class="textbox" name="time">
 
 
  </div>
  </div>
   <div class="col-sm-6">
  <input type="Submit" value="CONFIRM" class="button" name="submit">
</div>
<div class="col-sm-6">
     <input type="Submit" value="BACK" class="button" name="submit">
  </div>
  
</div>

 
  
  
     
           
</form>
</body>
</html>