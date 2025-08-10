<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Login</title>
    <link rel="stylesheet" type="text/css" href="css/admin_login.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
	<style type="text/css"><%@ include file="css/admin_login.css" %></style>
	
	<style>
		body {
		
		   background-image: url('images/seat classroom.jpg');
		   background-repeat: no-repeat;
		   background-attachment: fixed; 
		   background-size: 100% 100%;
		}
    </style>

</head>
<body>
<div class="logo">
    <i class="fa fa-user" aria-hidden="true"></i> 
    </div>
    
 
	<div class="form">
	   <h1><b>Admin Login</b></h1><br><br>
			<form name="admin_login" action="admin_login" method="post">
				  <div class="id"><label for="fname"><b>Admin:</b></label></div>
				  <input type="text" style="height: 22px;" name="user_name" size="25"><br><br>
				  <div class="id1"><label for="lname"><b>Password:</b></label></div>
				  <input type="password" style="height: 22px;"  name="password" size="25"><br><br><br>
		 
		  <button class="button" type="submit" name="submit" value="Login"><b>Login</b></button><br><br><br>
		</form>
   </div>	

</body>
</html>