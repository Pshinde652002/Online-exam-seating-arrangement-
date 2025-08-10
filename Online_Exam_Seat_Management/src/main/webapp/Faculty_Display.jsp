<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ page import="java.io.*" %>   
 <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Faculty Display</title>
    <link rel="stylesheet" type="text/css" href="css/Faculty_Display.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <style type="text/css"><%@ include file="css/Faculty_Display.css" %></style>
	<%@ include file="sample1.jsp" %>
</head>
<body>
<div class="main">
 <br>
	 <center><h1>Faculty Information</h1></center><br><br>
	   <table>
	     <tr>
			 <th>Faculty ID</th>
			 <th>Faculty Name</th>
			 <th>Department</th>
			 <th>Classroom No</th>
	 
	    </tr>
	 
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
			  
		
		%> 
	 	
	 		<input type="hidden" name="FACULTY_ID" value="<%= rs.getString("FACULTY_ID") %>">
	 		<input type="hidden" name="FACULTY_NAME" value="<%= rs.getString("FACULTY_NAME") %>">
	 		<input type="hidden" name="DEPARTMENT" value="<%= rs.getString("DEPARTMENT") %>"> 
	 		<input type="hidden" name="CLASSROOM_NO" value="<%= rs.getString("CLASSROOM_NO") %>">
	 		
	 	  <tr>
				   <td> <%= rs.getString("FACULTY_ID") %> </td>
				   <td> <%= rs.getString("FACULTY_NAME") %> </td>
				   <td> <%= rs.getString("DEPARTMENT") %> </td>
				   <td> <%= rs.getString("CLASSROOM_NO") %> </td>
				  
		  </tr>
	 	
	 <% } %>
	 
	 </table>


</body>
</html>