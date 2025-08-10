<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Sample navigation1</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/sample1.css" %></style>
</head>
<body>
   <div class="navbar">
  
  <div class="dropdown">
    <button class="dropbtn" > 
      <i class="fa fa-list"></i>
    </button>
    
    <div class="dropdown-content">
    <div class="m">
       <ul>
  <li><a class="Active" href="demo.jsp">Home</a></li>
  <li><a href="Student_Search.jsp">Search You</a></li>
   <li><a href="Faculty_Display.jsp">Faculty</a></li>
  <li><a href="Contact_Us.jsp">Contact-Us</a></li>
  <li><a href="About_Us.jsp">About</a></li>
</ul>	  
	</div>	  
    </div>
  </div>
  <li><a class="Active" href=About_Us.jsp>About</a></li>
  <li><a href="Contact_Us.jsp">Contact-Us</a></li>
  <li><a href="Faculty_Display.jsp">Faculty</a></li>
  <li><a href="Student_Search.jsp">Search You</a></li>
  <li><a href="demo.jsp">Home</a></li>
		   
</div>
</body>
</html>