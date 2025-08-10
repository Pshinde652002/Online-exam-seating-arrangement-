<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ page import="java.io.*" %>   
 <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Seat Table</title>
    <link rel="stylesheet" type="text/css" href="css/Seat_Table.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Seat_Table.css" %></style>
	<%@ include file="sample.jsp" %>
</head>
<body>
   <div class="main">
    <br>
	 <center><h1>Seating Arrangement List</h1></center><br><br>
	 <table>
	 <tr>
			 <th>SEAT_ID</th>
			 <th>DEPARTMENT</th>
			 <th>YEAR</th>
			 <th>SEMESTER</th>
			 <th>START_PRN</th>
			 <th>END_PRN</th>
			 <th>SUBJECT</th>
			 <th>CLASSROOM_NO</th>
			 <th>DATE</th>
			 <th>TIME</th>
	 
	 </tr>
	 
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
			  
		
		%> 
	 	<form name="Seat_Table" action="Seat_Table" method="post">
	 		<input type="hidden" name="SEAT_ID" value="<%= rs.getString("SEAT_ID") %>">
	 		<input type="hidden" name="DEPARTMENT" value="<%= rs.getString("DEPARTMENT") %>">
	 		<input type="hidden" name="YEAR" value="<%= rs.getString("YEAR") %>">
	 		<input type="hidden" name="SEMESTER" value="<%= rs.getString("SEMESTER") %>"> 
	 		<input type="hidden" name="START_PRN" value="<%= rs.getString("START_PRN") %>"> 
	 		<input type="hidden" name="END_PRN" value="<%= rs.getString("END_PRN") %>">
	 		<input type="hidden" name="SUBJECT" value="<%= rs.getString("SUBJECT") %>">
	 		<input type="hidden" name="CLASSROOM_NO" value="<%= rs.getString("CLASSROOM_NO") %>">
	 		<input type="hidden" name="DATE" value="<%= rs.getString("DATE") %>">
	 		<input type="hidden" name="TIME" value="<%= rs.getString("TIME") %>">
	 		
	 		
	 	 <tr>
				   <td> <%= rs.getString("SEAT_ID") %> </td>
				   <td> <%= rs.getString("DEPARTMENT") %> </td>
				   <td> <%= rs.getString("YEAR") %> </td>
				   <td> <%= rs.getString("SEMESTER") %> </td>
				   <td> <%= rs.getString("START_PRN") %> </td>
				   <td> <%= rs.getString("END_PRN") %> </td>
				   <td> <%= rs.getString("SUBJECT") %> </td>
				   <td> <%= rs.getString("CLASSROOM_NO") %> </td>
				   <td> <%= rs.getString("DATE") %> </td>
				   <td> <%= rs.getString("TIME") %> </td>
				   
				   
		 </tr>
	 	</form>
	 <% } %>
	 
	 </table>
   
</body>
</html>