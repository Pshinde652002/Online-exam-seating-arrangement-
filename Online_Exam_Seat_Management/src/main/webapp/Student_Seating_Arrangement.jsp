<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="java.io.*" %>   
<%@ page import="java.sql.*" %> 

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student Seating Arrangement</title>
    <link rel="stylesheet" type="text/css" href="css/Student_Seating_Arrangement.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
	<style type="text/css"><%@ include file="css/Student_Seating_Arrangement.css" %></style>
	<%@ include file="sample.jsp" %>
	
</head>
<body>

<% 
	  long id = 0;
	  Connection cn = null;
	  Statement st = null;
	  ResultSet rs = null;
	 
	  Class.forName("com.mysql.jdbc.Driver");
	  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/exam_seat_arrangement","root","root"); 
	  String sql = "select * from seat_arrangement ";
	  st = cn.createStatement();
	  rs = st.executeQuery(sql);
	  
	  while(rs.next())
	  {
	  	id = rs.getInt("SEAT_ID")+1;
	  }

%>

	<div class="main"><br>
	<center><h1>Seat Arrangement</h1></center><br>
		<form name="seat_arrangement" action="seat_arrangement" method="post">
			 <div class="m1">
				 <div class="col-sm-4">
					 <div class="cont1">
						 <label><b>Seat_Id:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="seat_id" value="<%= id%>"><br><br><br>
						 
						 <label><b>Start PRN:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="s_prn"><br><br><br>
						 
						 <label><b>End PRN:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="e_prn"><br><br><br>
					 
					 </div>
				 </div>
			 
				 <div class="col-sm-4">
					 <div class="cont2">
						<label><b>Department:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="department" value="<%= session.getAttribute("Branch_Name") %>"><br><br><br>
						 
						 <label><b>Year:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="year" value="<%= session.getAttribute("Year") %>"><br><br><br>
						 
						 <label><b>Classroom No.:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="class_no"><br><br><br>
						 
						 <label><b>Date:</b></label><br>
						 <input type="date" style="height:20px; width: 200px;" name="date"><br><br><br>
					 </div>
				 </div>
			 
				 <div class="col-sm-4">
					 <div class="cont3">
						 <label><b>Semester:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="semester" value="<%= session.getAttribute("Semester") %>"><br><br><br>
						 
						 <label><b>Subject:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="subject"><br><br><br>
						 
						 <label><b>Time:</b></label><br>
						 <input type="time" style="height:20px; width: 200px;" name="time"><br><br><br>
					 </div>
				 </div>
			 </div>	
		 
			 <center>
				  <button class="btn" type="submit" name="submit" value="Add"><b>Add</b></button>
				  <button class="btn" type="submit" name="submit" value="Update"><b>Update</b></button>
				  <button class="btn" type="submit" name="submit" value="Delete"><b>Delete</b></button>
			  </center>
		 </form>
	</div>

</body>
</html>