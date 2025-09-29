<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<style><%@include file="Admin_navbar.jsp"%></style>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">
<style ><%@include file="css/add_package.css"%></style>
 <script type="text/javascript" src="css/validation.js"></script>


<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body style="background-color: darkgray">
<form action="add_package" method="post">
<br><br>

<h2>Add Package...</h2>   
     
  
   
   <div class="box"><br>
   
   <div class="row">
   <div class="col-sm-6">
   <input type="text" placeholder="Package Name" class="textbox" name="Package_Name" onkeypress="return isString(event)">
   </div>
    <div class="col-sm-6">
    <input type="file" placeholder="Add Photo" class="textbox" name="image">
   </div>
   </div>
   
    <div class="row">
     <div class="col-sm-6">
     <input type="text" placeholder="Duration" class="textbox" name="Duration">
     </div>
      <div class="col-sm-6">
      <input type="text" placeholder="Amount" class="textbox" name="Amount" onkeypress="return isNumber(event)" maxlength="10">
     </div>
    </div>
    <br>
   <h3 style="margin-left:0px;">Servises</h3>
    <div class="row">
     <div class="col-sm-6">
     <input type="text" placeholder="Servises1" class="textbox" name="Servises1" onkeypress="return isString(event)">
     </div>
      <div class="col-sm-6">
      <input type="text" placeholder="Servises2" class="textbox" name="Servises2" onkeypress="return isString(event)">
     </div>
    </div>
   
    <div class="row">
     <div class="col-sm-6">
     <input type="text" placeholder="Servises3" class="textbox" name="Servises3" onkeypress="return isString(event)">
     </div>
      <div class="col-sm-6">
     </div>
    </div>
    <br>
     <h3 style="margin-left:0px;">Hotels Name</h3>
    <div class="row">
     <div class="col-sm-6">
     <input type="text" placeholder="Hotel Name1" class="textbox" name="Hotels_Name1" onkeypress="return isString(event)">
     </div>
      <div class="col-sm-6">
      <input type="text" placeholder="Hotel Name2" class="textbox" name="Hotels_Name2" onkeypress="return isString(event)">
     </div>
    </div>
   
    <div class="row">
     <div class="col-sm-6">
     <input type="text" placeholder="Hotel Name3" class="textbox" name="Hotels_Name3" onkeypress="return isString(event)">
     </div><br>
      <div class="col-sm-6">
     </div>
    </div>
    <br>
     <h3 style="margin-left:0px;">Photos</h3>
    <div class="row">
     <div class="col-sm-6">
     <input type="file" placeholder="Photos" class="textbox" name="image1">
     </div>
      <div class="col-sm-6">
      <input type="file" placeholder="Photos" class="textbox" name="image2">
     </div>
    </div>
   
    <div class="row">
     <div class="col-sm-6">
     <input type="file" placeholder="Photos" class="textbox" name="image3">
     </div>
      <div class="col-sm-6">
        <input type="file" placeholder="Photos" class="textbox" name="image4">
     </div>
    </div>
   
   
   

 <div class="row">
  <div class="col-sm-6">
  <input type="Submit" value="Add" class="button" name="submit">
</div>
<div class="col-sm-6">
     <input type="Submit" value="CANCEL" class="button1" name="submit">
  </div>
  </div>
  

</div>
<br>
</form>
</body>
</html>