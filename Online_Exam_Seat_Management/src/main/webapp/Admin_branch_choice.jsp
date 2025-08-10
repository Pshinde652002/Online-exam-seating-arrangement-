<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin_branch_choice</title>

	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
	<style type="text/css"><%@ include file="css/admin_branch_choice.css" %></style>
	<%@ include file="sample.jsp" %>
	
</head>
<body>

 <div class="main"><br>
 <form name="admin_branch_choice" action="admin_branch_choice" method="post">
    <div class="admin">
		  <label class="branch" for="branch"><b>Branch Name:</b></label><br>
		  <select name="branch" style="height: 35px; width: 290px; border-radius:10px;" id="branch" >
		    <option value="select_branch">select branch</option>
		    <option value="cse">CSE</option>
		    <option value="etc">E&TC</option>
		    <option value="electrical">ELECTRICAL</option>
		    <option value="mech">MECHANICAL</option>
		    <option value="civil">CIVIL</option>
		  </select><br><br>
		  
		  <label class="year" for="year"><b>Year:</b></label><br>
		  <select name="year" style="height: 35px; width: 290px; border-radius:10px;" id="year">
		    <option value="select_year">select year</option>
		    <option value="fy">F.Y</option>
		    <option value="sy">S.Y</option>
		    <option value="ty">T.Y</option>
		    <option value="btech">B.tech</option>
		  </select><br><br>
		  
		  <label class="sem" for="sem"><b>Semester:</b></label><br>
		  <select name="sem" style="height: 35px; width: 290px; border-radius:10px;" id="sem">
		    <option value="select_sem">select sem</option>
		    <option value="i">I</option>
		    <option value="ii">II</option>
		    <option value="iii">III</option>
		    <option value="iv">IV</option>
		    <option value="v">V</option>
		    <option value="vi">VI</option>
		    <option value="vii">VII</option>
		    <option value="viii">VIII</option>
		  </select><br><br>
		  
		  <label class="choice" for="choice"><b>Select Form:</b></label><br>
		  <select name="choice" style="height: 35px; width: 290px; border-radius:10px;" id="choice" >
		    <option value="select_target">select Form</option>
		    <option value="STUDENT INFORMATION">STUDENT INFORMATION</option>
		    <option value="FACULTY INFORMATION">FACULTY INFORMATION</option>
		    <option value="SEAT ARRANGEMENT">SEAT ARRANGEMENT</option>
		    
		  </select><br><br><br>
		  
		  <center><button class="btn" type="submit" name="submit" value="Next">Next</button></center>
    </div>
   </form> 
 </div>
 
</body>
</html>