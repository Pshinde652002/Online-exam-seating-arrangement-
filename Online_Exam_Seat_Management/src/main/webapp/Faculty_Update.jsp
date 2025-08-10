<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Faculty Update</title>
    <link rel="stylesheet" type="text/css" href="css/Faculty_Update.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Faculty_Update.css" %></style>
	<%@ include file="sample.jsp" %>
</head>
<body>
     <div class="main">
       <br>
 	     <center><h1>Faculty Update</h1></center><br><br>
 		  <form name="faculty_update" action="faculty_update" method="post">
	           <div class="p">
					 <div class="col-sm-6">
						 <div class="cont">
							 <label><b>Faculty ID:</b></label><br>
							 <input type="text" style="height:20px; width: 200px;" name="faculty_id" value="<%=session.getAttribute("FACULTY_ID") %>"><br><br><br>
							 
							 <label><b>Classroom No.:</b></label><br>
							 <input type="text" style="height:20px; width: 200px;" name="classroom_no" value="<%=session.getAttribute("CLASSROOM_NO") %>"><br><br><br>
							 
							 <label><b>Phone Number:</b></label><br>
							 <input type="text" style="height:20px; width: 200px;" name="phone_no" value="<%=session.getAttribute("PHONE_NO") %>"><br><br><br>
							 
							 <label><b>Date:</b></label><br>
							 <input type="date" style="height:20px; width: 200px;" name="date" value="<%=session.getAttribute("DATE") %>"><br><br><br>
						 
						 
						 </div>
					 </div>
				 
					 <div class="col-sm-6">
						 <div class="cont1">
							 <label><b>Faculty Name:</b></label><br>
							 <input type="text" style="height:20px; width: 200px;" name="faculty_name" value="<%=session.getAttribute("FACULTY_NAME") %>"><br><br><br>
							 
							 <label class="branch" for="branch"><b>Department:</b></label><br>
							  <input type="text" style="height:20px; width: 200px;" name="branch" value="<%= session.getAttribute("DEPARTMENT") %>"><br><br><br>
							  
							  <label><b>Email ID:</b></label><br>
							 <input type="text" style="height:20px; width: 200px;" name="email" value="<%=session.getAttribute("EMAIL") %>"><br><br><br>
							 
							  <label><b>Time:</b></label><br>
							 <input type="time" style="height:20px; width: 200px;" name="time" value="<%=session.getAttribute("TIME") %>"><br><br><br>
						 
						  
						  </div>
					  </div>
	            </div>
	            
			  <center>				
				  <button class="btn" type="submit" name="submit" value="Update"><b>Update</b></button>
				  <button class="btn" type="submit" name="submit" value="Delete"><b>Delete</b></button>
			  </center>
         </form>
 </div>

</body>
</html>