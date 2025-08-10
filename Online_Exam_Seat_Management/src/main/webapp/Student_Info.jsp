<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="java.io.*" %>   
<%@ page import="java.sql.*" %> 
 
 
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student_Info</title>
    <link rel="stylesheet" type="text/css" href="css/Student_Info.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Student_Info.css" %></style>
	<%@ include file="sample.jsp" %>
	<style>

</style>
</head>
<body>


 <% 
	  long id = 0;
	  Connection cn = null;
	  Statement st = null;
	  ResultSet rs = null;
	 
	  Class.forName("com.mysql.jdbc.Driver");
	  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/exam_seat_arrangement","root","root"); 
	  String sql = "select * from stu_info ";
	  st = cn.createStatement();
	  rs = st.executeQuery(sql);
	  
	  while(rs.next())
	  {
	  	id = rs.getInt("STU_ID")+1;
	  }

%> 

 <div class="main">
 <br>
 <center><h1>Student Information</h1></center><br><br>
 <form name="stu_info" action="stu_info" method="post">
 <div class="p">
 <div class="col-sm-4">
 <div class="cont">
 <label><b>Student_Id:</b></label><br>
 <input type="text" style="height:20px; width: 200px;" name="stu_id" value="<%= id%>"><br><br><br>
 
 <label><b>Roll No.:</b></label><br>
 <input type="text" style="height:20px; width: 200px;" name="roll_no"><br><br><br>
 
 <label><b>PRN:</b></label><br>
 <input type="text" style="height:20px; width: 200px;" name="prn"><br><br><br>
 </div>
 </div>
 
 <div class="col-sm-4">
 <div class="cont1">
 
 <label><b>Student Name:</b></label><br>
 <input type="text" style="height:20px; width: 200px;" name="student_name"><br><br><br>
 
 <label><b>Phone Number:</b></label><br>
 <input type="text" style="height:20px; width: 200px;" name="phone_number"><br><br><br>
 
 <label><b>Email-ID:</b></label><br>
 <input type="text" style="height:20px; width: 200px;" name="email_id"><br><br><br>
 </div>
 </div>
 
 <div class="col-sm-4">
 <div class="cont2">
 
 <label class="branch" for="branch"><b>Branch Name:</b></label><br>
  <input type="text" style="height:20px; width: 200px;" name="branch" value="<%= session.getAttribute("Branch_Name") %>"><br><br><br>
  
  <label class="year" for="year"><b>Year:</b></label><br>
  <input type="text" style="height:20px; width: 200px;" name="year" value="<%= session.getAttribute("Year") %>"><br><br><br>
  
  <label class="sem" for="sem"><b>Semester:</b></label><br>
  <input type="text" style="height:20px; width: 200px;" name="sem" value="<%= session.getAttribute("Semester") %>"><br>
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