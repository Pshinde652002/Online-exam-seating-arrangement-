<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="java.io.*" %>   
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Contact Table</title>
    <link rel="stylesheet" type="text/css" href="css/Contact_Table.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
	<style type="text/css"><%@ include file="css/Contact_Table.css" %></style>
	<%@ include file="sample.jsp" %>
</head>
<body>
     <div class="main">
       <br>
	      <center><h1>Student Feedback</h1></center><br><br>
	 
	 <table>
	 <tr>
			 <th>Name</th>
			 <th>Email ID</th>
			 <th>Message</th>
			 
	 </tr>
	 
	 
	  <% 
			  long id = 0;
			  Connection cn = null;
			  Statement st = null;
			  ResultSet rs = null;
			 
			  Class.forName("com.mysql.jdbc.Driver");
			  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/exam_seat_arrangement","root","root"); 
			  String sql = "select * from contact_us ";
			  st = cn.createStatement();
			  rs = st.executeQuery(sql);
			  
			  while(rs.next())
			  {
			  
		
		%> 
	 	<form name="Contact_Table" action="Contact_Table" method="post">
	 		<input type="hidden" name="NAME" value="<%= rs.getString("NAME") %>">
	 		<input type="hidden" name="EMAIL" value="<%= rs.getString("EMAIL") %>"> 
	 		<input type="hidden" name="MESSAGE" value="<%= rs.getString("MESSAGE") %>">
	 		
	 		
	 	 <tr>
				   <td> <%= rs.getString("NAME") %> </td>
				   <td> <%= rs.getString("EMAIL") %> </td>
				   <td> <%= rs.getString("MESSAGE") %> </td>
				       
		 </tr>
	 	</form>
	 <% } %>
	 
	 </table>
     
</body>
</html>