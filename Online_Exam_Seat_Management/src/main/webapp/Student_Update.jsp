<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student Update</title>
  <link rel="stylesheet" type="text/css" href="css/Student_Update.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Student_Update.css" %></style>
	<%@ include file="sample.jsp" %>
</head>
<body>
     <div class="main">
        <br>
          <center><h1>Student Update</h1></center><br><br>
             <form name="stu_update" action="stu_update" method="post">
				 <div class="p">
				 <div class="col-sm-4">
				 <div class="cont">
				 <label><b>Student_Id:</b></label><br>
				 <input type="text" style="height:20px; width: 200px;" name="stu_id" value="<%=session.getAttribute("STU_ID") %>"><br><br><br>
				 
				 <label><b>Roll No.:</b></label><br>
				 <input type="text" style="height:20px; width: 200px;" name="roll_no" value="<%=session.getAttribute("ROLL_NO") %>"><br><br><br>
				 
				 <label><b>PRN:</b></label><br>
				 <input type="text" style="height:20px; width: 200px;" name="prn" value="<%=session.getAttribute("PRN") %>"><br><br><br>
				 </div>
				 </div>
				 
				 <div class="col-sm-4">
				 <div class="cont1">
				 
				 <label><b>Student Name:</b></label><br>
				 <input type="text" style="height:20px; width: 200px;" name="student_name" value="<%=session.getAttribute("STU_NAME") %>"><br><br><br>
				 
				 <label><b>Phone Number:</b></label><br>
				 <input type="text" style="height:20px; width: 200px;" name="phone_number" value="<%=session.getAttribute("PHONE_NO") %>"><br><br><br>
				 
				 <label><b>Email-ID:</b></label><br>
				 <input type="text" style="height:20px; width: 200px;" name="email_id" value="<%=session.getAttribute("EMAIL") %>"><br><br><br>
				 </div>
				 </div>
				 
				 <div class="col-sm-4">
				 <div class="cont2">
				 
				 <label class="branch" for="branch"><b>Branch Name:</b></label><br>
				  <input type="text" style="height:20px; width: 200px;" name="branch" value="<%= session.getAttribute("BRANCH_NAME") %>"><br><br><br>
				  
				  <label class="year" for="year"><b>Year:</b></label><br>
				  <input type="text" style="height:20px; width: 200px;" name="year" value="<%= session.getAttribute("YEAR") %>"><br><br><br>
				  
				  <label class="sem" for="sem"><b>Semester:</b></label><br>
				  <input type="text" style="height:20px; width: 200px;" name="sem" value="<%= session.getAttribute("SEMESTER") %>"><br>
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