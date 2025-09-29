<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
	 <style><%@include file="css/Payment_Page.css"%></style>
	  <script type="text/javascript" src="css/validation.js"></script>
	 
</head>
<body>
<div class="main">
<form action="Payment_Page" method="post">
<input type="submit" value=" " name="submit" class="btnimg">
<div class="whitbox">

<div class="row">
<div class="col-sm-6">
<h3>BILLING ADDRESS</h3>
</div>
<div class="col-sm-6">
<h3>PAYMENT</h3>
</div>
</div>

<div class="row">
<div class="col-sm-6">
<label class="lab">Full_name:</label><br>
<input type="text" placeholder="Enter name" class="textbox" name="Full_name" onkeypress="return isString(event)"><br>
<label class="lab">Emails:</label><br>
<input type="text"  placeholder="Enter email" class="textbox" name="Email"><br>
</div>
<div class="col-sm-6">
<label class="lab">Accepted_Card:</label><br><br>
<img src="images/traval6.jpg" class="image" ><br>
</div>

</div>

<div class="row">
<div class="col-sm-6">
<label class="lab">Address</label><br>
<input type="text"  placeholder="Enter address" class="textbox" name="Address"><br>
</div>
<div class="col-sm-6">
<label class="lab">Credit_card_number:</label><br>
<input type="text"  placeholder="Enter card number" name="Credit_card_number"  onkeypress="return isNumber(event)" maxlength="16"><br>
</div>
</div>

<div class="row">
<div class="col-sm-6">
<label class="lab">City:</label><br>
<input type="text"  placeholder="Enter City" class="textbox" name="City" onkeypress="return isString(event)"><br>
</div>
<div class="col-sm-6">
<label class="lab">Exp_month:</label><br>
<input type="text"  placeholder="Enter Month" class="textbox" name="Exp_month" onkeypress="return isString(event)"><br>
</div>
</div>

<div class="row">
<div class="col-sm-6">
<label class="lab">State:</label><br>
<input type="text"  placeholder="Enter State" class="textbox" name="State" onkeypress="return isString(event)"><br>
</div>
<div class="col-sm-6">
<label class="lab">Exp_year:</label><br>
	<select class="textbox" name="Exp_year">
	
    <option>2022</option>
	<option>2023</option>
	<option>2024</option>
	<option>2025</option>
    </select>
</div>
</div>


<div class="row">
<div class="col-sm-6">
<label class="lab">Zip_code:</label> <br>
<input type="number"  placeholder="Zip code" class="textbox" name="Zip_code">
</div>
<div class="col-sm-6">
<label class="lab">CVV:</label><br>
    <input type="number"  placeholder="CVV" class="textbox" name="CVV">
</div>
</div>
<br>
    <label class="lab12">Amount : </label>
    
    <label class="lab13"> <%=session.getAttribute("Total_Amount") %></label><label>Rs</label>
   <br><br>
<input type="submit" value="Pay" class="btn" name="submit">    
<br>
<br>
 </div>
 </form>
 </div>
</body>
</html>



    