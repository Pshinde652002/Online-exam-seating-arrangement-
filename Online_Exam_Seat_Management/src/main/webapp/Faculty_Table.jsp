<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="java.io.*" %>   
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Faculty Table</title>
    <link rel="stylesheet" type="text/css" href="css/Faculty_Table.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Faculty_Table.css" %></style>
	<%@ include file="sample.jsp" %>
</head>
<body>
   <div class="main">
    <br>
	 <center><h1>Faculty List</h1></center><br><br>
	 <table>
	 <tr>
			 <th>Faculty ID</th>
			 <th>Faculty Name</th>
			 <th>Department</th>
			 <th>Classroom No</th>
			 <th>Phone No</th>
			 <th>Email</th>
			 <th>Date</th>
			 <th>Time</th>
	 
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
	 	<form name="Faculty_Table" action="Faculty_Table" method="post">
	 		<input type="hidden" name="FACULTY_ID" value="<%= rs.getString("FACULTY_ID") %>">
	 		<input type="hidden" name="FACULTY_NAME" value="<%= rs.getString("FACULTY_NAME") %>">
	 		<input type="hidden" name="DEPARTMENT" value="<%= rs.getString("DEPARTMENT") %>">
	 		<input type="hidden" name="CLASSROOM_NO" value="<%= rs.getString("CLASSROOM_NO") %>">
	 		<input type="hidden" name="PHONE_NO" value="<%= rs.getString("PHONE_NO") %>"> 
	 		<input type="hidden" name="EMAIL" value="<%= rs.getString("EMAIL") %>">
	 		<input type="hidden" name="DATE" value="<%= rs.getString("DATE") %>">
	 		<input type="hidden" name="TIME" value="<%= rs.getString("TIME") %>">
	 		
	 		
	 	 <tr>
				   <td> <%= rs.getString("FACULTY_ID") %> </td>
				   <td> <%= rs.getString("FACULTY_NAME") %> </td>
				   <td> <%= rs.getString("DEPARTMENT") %> </td>
				   <td> <%= rs.getString("CLASSROOM_NO") %> </td>
				   <td> <%= rs.getString("PHONE_NO") %> </td>
				   <td> <%= rs.getString("EMAIL") %> </td>
				   <td> <%= rs.getString("DATE") %> </td>
				   <td> <%= rs.getString("TIME") %> </td>
				   
				   <td> <input class="btn" type="submit" name="submit" value="update"> </td> 
		 </tr>
	 	</form>
	 <% } %>
	 
	 </table><br><br>
	 
	 </div>
</body>
</html>