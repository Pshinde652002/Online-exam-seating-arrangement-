<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.io.*" %>   
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Faculty Information</title>
    <link rel="stylesheet" type="text/css" href="css/Faculty_Information.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Faculty_Information.css" %></style>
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
	  String sql = "select * from faculty_info ";
	  st = cn.createStatement();
	  rs = st.executeQuery(sql);
	  
	  while(rs.next())
	  {
	  	id = rs.getInt("FACULTY_ID")+1;
	  }

    %> 
		<div class="main">
		 <br>
		 <center><h1>Faculty Information</h1></center><br><br>
			 <form name="faculty_information" action="faculty_information" method="post">
				 <div class="p">
					 <div class="col-sm-6">
						 <div class="cont">
						 <label><b>Faculty ID:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="faculty_id" value="<%= id%>"><br><br><br>
						 
						 <label><b>Classroom No.:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="classroom_no"><br><br><br>
						 
						 <label><b>Phone Number:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="phone_no"><br><br><br>
						 
						 <label><b>Date:</b></label><br>
						 <input type="date" style="height:20px; width: 200px;" name="date"><br><br><br>
						 
						 
						 </div>
					 </div>
			 
					 <div class="col-sm-6">
						 <div class="cont1">
						 <label><b>Faculty Name:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="faculty_name"><br><br><br>
						 
						 <label class="branch" for="branch"><b>Department:</b></label><br>
						  <input type="text" style="height:20px; width: 200px;" name="branch" value="<%= session.getAttribute("Branch_Name") %>"><br><br><br>
						  
						  <label><b>Email ID:</b></label><br>
						 <input type="text" style="height:20px; width: 200px;" name="email"><br><br><br>
						 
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