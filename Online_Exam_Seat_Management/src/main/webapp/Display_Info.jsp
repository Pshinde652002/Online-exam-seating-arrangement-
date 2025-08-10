<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    
 <%@ page import="java.io.*" %>   
 <%@ page import="java.sql.*" %>  
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Display_Info</title>
    <link rel="stylesheet" type="text/css" href="css/Display_Info.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Display_Info.css" %></style>
	<%@ include file="sample1.jsp" %>
</head>
<body>


 <div class="main">
 
	 <br>
	  <center><h1>Your Information</h1></center><br><br>
	  
	 <% 
	  
	  Connection cn = null;
	  Statement st = null;
	  ResultSet rs = null;
	 
	  Class.forName("com.mysql.jdbc.Driver");
	  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/exam_seat_arrangement","root","root"); 
	  String sql = "select  stu_info.ROLL_NO, stu_info.PRN, stu_info.STU_NAME, seat_arrangement.START_PRN, seat_arrangement.END_PRN, seat_arrangement.SUBJECT, seat_arrangement.CLASSROOM_NO, seat_arrangement.DATE, seat_arrangement.TIME from seat_arrangement join stu_info on seat_arrangement.START_PRN <= '"+session.getAttribute("PRN")+"' && END_PRN >= '"+session.getAttribute("PRN")+"' where stu_info.PRN = '"+session.getAttribute("PRN")+"'  ";
	  st = cn.createStatement();
	  rs = st.executeQuery(sql);
	  
	  while(rs.next())
	  {
	 
	 %> 
	 <form name="your_information" action="your_information" method="post">
	 	<div class="p">
	 		<div class="col-sm-6">
	 			<div class="cont">
				  <label><b>PRN: <%=  rs.getString("PRN")   %> </b></label><br><br>
				  <label><b>Classroom: <%= rs.getString("CLASSROOM_NO") %> </b></label><br><br>
				  <label><b>Subject: <%= rs.getString("SUBJECT") %> </b></label><br><br>
				  <label><b>Time:  <%= rs.getString("TIME") %>   </b></label><br><br> 
	 			</div>
	 		</div>
	 
	 		<div class="col-sm-6">
	 			<div class="cont1">
				  <label><b>Name: <%= rs.getString("STU_NAME") %></b></label><br><br>
				  <label><b>Seat No.: <%= rs.getString("ROLL_NO") %></b></label><br><br>
				  <label><b>Date:  <%= rs.getString("DATE") %> </b></label><br><br> 
	  			</div>
	  		</div>
	  </div> 
	 </form>
	 
	 <% } %>
  
 </div>

</body>
</html>