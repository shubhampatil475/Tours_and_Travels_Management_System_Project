


<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/Driver_Details.css"%></style>

</head>
<body>
<form action="Driver_Details" method="post">


<div class="whitediv">
<div class="box1">
<h1>Driver details</h1>
</div><br><br>
<div class="row">
<div class="col-sm-3"><label class="lab">Driver ID:</label></div>
<div class="col-sm-3"><input type="text" class="textbox2" name="Driver_ID"></div>
<div class="col-sm-3"><label class="lab" >Joining Date:</label></div>
<div class="col-sm-3"><input type="Date" class="textbox2" name="Joining_Date"></div>
</div><br><br>


<div class="row">
<div class="col-sm-3"><label class="lab">Full Name:</label></div>
<div class="col-sm-3"><input type="text" class="textbox2" name="Full_Name"></div>
<div class="col-sm-3"><label class="lab" >License No:</label></div>
<div class="col-sm-3"><input type="text" class="textbox2" name="License_No"></div>
</div><br><br>


<div class="row">
<div class="col-sm-3"><label class="lab">address:</label></div>
<div class="col-sm-3"><input type="text" class="textbox2" name="address"></div>
<div class="col-sm-3"><label class="lab" >License type:</label></div>
<div class="col-sm-3"><select class="textbox2" name="License_type">
                         <option>Type</option>
                         <option>Learner's driving license</option>
	                     <option>Permanent driving license</option>
	                    <option>Commercial driving license</option>
	                    <option>International driving permit</option>
	                    
	                                  </select>
                                        </div>
</div><br><br>


<div class="row">
<div class="col-sm-3"><label class="lab">Phone No:</label></div>
<div class="col-sm-3"><input type="text" class="textbox2" name="Phone_No"></div>
<div class="col-sm-3"><label class="lab" >License Issue Date:</label></div>
<div class="col-sm-3"><input type="Date" class="textbox2" name="License_Issue_Date"></div>
</div><br><br>


<div class="row">
<div class="col-sm-3"><label class="lab">Date of birth:</label></div>
<div class="col-sm-3"><input type="Date" class="textbox2" name="Date_of_birth"></div>
<div class="col-sm-3"><label class="lab" >Exprie Date:</label></div>
<div class="col-sm-3"><input type="Date" class="textbox2" name="Exprie_Date"></div>
</div><br><br>

<div class="row">
<div class="col-sm-6"><input type="submit" class="button" value="Submit" name="submit"></div>
<div class="col-sm-3"><input type="submit" class="button1" value="New" name="submit"></div>
</div>


</div>

</form>
</body>
</html>