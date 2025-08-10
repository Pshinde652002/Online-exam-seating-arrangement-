<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="java.io.*" %>   
<%@ page import="java.sql.*" %> 

    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student_Table</title>
   <link rel="stylesheet" type="text/css" href="css/Student_Table.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Student_Table.css" %></style>
	<%@ include file="sample.jsp" %>
</head>
<body>
   <div class="main">
    <br>
	 <center><h1>Student List</h1></center><br><br>
	 <table>
	 <tr>
			 <th>Student ID</th>
			 <th>Student Name</th>
			 <th>Department</th>
			 <th>Roll No</th>
			 <th>PRN</th>
			 <th>Email Id</th>
			 <th>Phone Number</th>
			 <th>Year</th>
	         <th>Semester</th>
	 </tr>
	 
	 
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
			  
		
		%> 
	 	<form name="Studnet_Table" action="Studnet_Table" method="post">
	 		<input type="hidden" name="STU_ID" value="<%= rs.getString("STU_ID") %>">
	 		<input type="hidden" name="STU_NAME" value="<%= rs.getString("STU_NAME") %>"> 
	 		<input type="hidden" name="BRANCH_NAME" value="<%= rs.getString("BRANCH_NAME") %>">
	 		<input type="hidden" name="ROLL_NO" value="<%= rs.getString("ROLL_NO") %>">
	 		<input type="hidden" name="PRN" value="<%= rs.getString("PRN") %>">
	 		<input type="hidden" name="EMAIL" value="<%= rs.getString("EMAIL") %>">
	 		<input type="hidden" name="PHONE_NO" value="<%= rs.getString("PHONE_NO") %>"> 
	 		<input type="hidden" name="YEAR" value="<%= rs.getString("YEAR") %>">
	 		<input type="hidden" name="SEMESTER" value="<%= rs.getString("SEMESTER") %>">
	 		
	 	 <tr>
				   <td> <%= rs.getString("STU_ID") %> </td>
				   <td> <%= rs.getString("STU_NAME") %> </td>
				   <td> <%= rs.getString("BRANCH_NAME") %> </td>
				   <td> <%= rs.getString("ROLL_NO") %> </td>
				   <td> <%= rs.getString("PRN") %> </td>
				   <td> <%= rs.getString("EMAIL") %> </td>
				   <td> <%= rs.getString("PHONE_NO") %> </td>
				   <td> <%= rs.getString("YEAR") %> </td>
				   <td> <%= rs.getString("SEMESTER") %> </td> 
				   <td> <input class="btn" type="submit" name="submit" value="update"> </td> 
		 </tr>
	 	</form>
	 <% } %>
	 
	 </table>

</body>
</html>