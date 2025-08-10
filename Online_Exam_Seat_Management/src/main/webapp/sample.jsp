<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>sample navigation</title>
   
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/sample.css" %></style>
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
      <li><a class="Active" href="Home.jsp">Home</a></li>
		  <li><a href="Admin_branch_choice.jsp">Add Data</a></li>
		  <li><a href="Faculty_Table.jsp">Faculty Data</a></li>
		  <li><a href="Student_Table.jsp">Student Data</a></li>
		  <li><a href="Seat_Table.jsp">Seat Data</a></li>
		  <li><a href="Contact_Table.jsp">Feedback</a></li>
		  <li><a href="demo.jsp">Logout</a></li>
	  </ul>	  
	</div>	  
    </div>
  </div>
  <li><a href="demo.jsp">Logout</a></li>
    <li><a href="Contact_Table.jsp">Feedback</a></li>
	<li><a href="Seat_Table.jsp">Seat Data</a></li>
    <li><a href="Student_Table.jsp">Student Data</a></li>
		 <li><a href="Faculty_Table.jsp">Faculty Data</a></li>
		 <li><a href="Admin_branch_choice.jsp">Add Data</a></li>
		 <li><a href="Home.jsp">Home</a></li>
		   
</div>

</body>
</html>