<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <style ><%@include file="user_navbar.jsp"%></style>
    
<!DOCTYPE html>
<html>
<head>

<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/passenger_booking.css"%></style>


<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>

<body>
<form action="Edit_Booking" method="post">

<br>
<div class="row">
<div class="col-sm-3"></div>
<div class="col-sm-9">
<div class="box">
<h2> Edit Booking...</h2>

<div class="row">

<input type="hidden" name="book_id" value="<%= session.getAttribute("book_id") %>">
 <div class="col-sm-6">
  <div class="col-sm-6"><label class="lab">Passenger Name</label></div>
  <div class="col-sm-6"><input type="text" class="textbox" name="Passenger_Name" value="<%=session.getAttribute("Passenger_Name") %>"></div>
 </div>
 <div class="col-sm-6">
  <div class="col-sm-6"><label  class="lab">Address</label></div>
  <div class="col-sm-6"><input type="text" class="textbox" name="address" value="<%=session.getAttribute("address") %>" ></div>
 </div>

</div>

<div class="row">

 <div class="col-sm-6">
  <div class="col-sm-6"><label class="lab">Adhar Id</label></div>
  <div class="col-sm-6"><input type="text" class="textbox" name="Adhar_Id" value="<%=session.getAttribute("Adhar_Id") %>"></div>
 </div>
 <div class="col-sm-6">
  <div class="col-sm-6"><label  class="lab">Date</label></div>
  <div class="col-sm-6"><input type="date" class="textbox" name="date" value="<%=session.getAttribute("date") %>"></div>
 </div>

</div>

<div class="row">

 <div class="col-sm-6">
  <div class="col-sm-6"><label class="lab">Email-Id</label></div>
  <div class="col-sm-6"><input type="text" class="textbox" name="email_id" value="<%=session.getAttribute("email_id") %>"></div>
 </div>
 <div class="col-sm-6">
  <div class="col-sm-6"><label  class="lab">Package Name</label></div>
  <input type="hidden" name="package_name" value="<%=session.getAttribute("Package_Name")%>" >
		  <div class="col-sm-6"><input type="text" class="textbox" name="" value="<%=session.getAttribute("Package_Name")%>" disabled="disabled"></div>
 </div>

</div>

<div class="row">

 <div class="col-sm-6">
  <div class="col-sm-6"><label class="lab">Total Days</label></div>
  <input type="hidden" name="total_days" value="<%=session.getAttribute("Duration")%>" >
 <div class="col-sm-6"><input type="text" class="textbox" name="" value="<%=session.getAttribute("Duration")%>" disabled="disabled"></div>
 </div>
 <div class="col-sm-6">
  <div class="col-sm-6"><label  class="lab">Amount</label></div>
  		   <input type="hidden" name="amount" id="amount" value="<%=session.getAttribute("Amount")%>" >
		  <div class="col-sm-6"><input type="text" class="textbox" name="" value="<%=session.getAttribute("Amount")%>" disabled="disabled"></div>
 </div>

</div>

<div class="row">

 <div class="col-sm-6">
  <div class="col-sm-6"><label class="lab">No of Passenger</label></div>
  <div class="col-sm-6"><input type="text" class="textbox" name="no_of_pass"id="no_of_pass" onchange="myFunction()"></div>
 </div>
  <div class="col-sm-6">
  <div class="col-sm-6"><label class="lab">Total Amount</label></div>
  <div class="col-sm-6"><input type="text" class="textbox" name="Total_Amount" id="total" ></div>
 </div>

</div>



<div class="col-sm-6">
      <input type="submit" class="button" value="Book Now" name="submit">
      
</div>


<div class="col-sm-6">
       <input type="submit" class="button" value="Back" name="submit">
</div>

</div>
</div>
</div>
 
</form>

</body>

<script type="text/javascript">
  function myFunction()
  {
	 
	  var amount = document.getElementById("amount").value;
	  var no_of_pass = document.getElementById("no_of_pass"). value;
	  
	  var total = amount * no_of_pass; 
	  
	  document.getElementById("total").value= total;
	  
  }

</script>
</html>