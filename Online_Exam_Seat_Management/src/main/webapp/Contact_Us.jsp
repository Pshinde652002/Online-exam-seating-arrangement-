<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Contact_Us</title>
    <link rel="stylesheet" type="text/css" href="css/Contact_Us.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Contact_Us.css" %></style>
	<%@ include file="sample1.jsp" %>
</head>
<body>
  <div class="main">
  <center><h1>Contact Us</h1></center>
  
      <div class="p">
      
         <div class="col-sm-6">
           <div class="cont">
               <img src="images/contactus.jpg">
           </div>
         </div>
         
         <form name="contact_us" action="contact_us" method="post">
           <div class="col-sm-6">
         
             <div class="cont1">
		        <label><b>Name</b></label><br>
		        <input type="text" style="height:30px; width: 270px; border-radius:10px;" name="name"><br><br>
		           
		        <label><b>Email ID</b></label><br>
				<input type="text" style="height:30px; width: 270px; border-radius:10px;" name="email_id" ><br><br>
					 
				<label><b>Message</b></label><br>
				<input type="text" style="height:100px; width: 270px; border-radius:10px;" name="message"><br><br>
				<button class="btn" type="submit" name="submit" value="Submit">Submit</button>
            </div>
         </div>
        </form>
     </div>
  </div>
</body>
</html>