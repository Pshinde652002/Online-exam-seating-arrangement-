<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student Search</title>
   <link rel="stylesheet" type="text/css" href="css/Student_Search.css">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

	<style type="text/css"><%@ include file="css/Student_Search.css" %></style>
	<%@ include file="sample1.jsp" %>
</head>
<body>
	<div class="main">
	  <div class="col-sm-6">
	    <div class="cont">
	       
	    </div>
	  </div>
	  
	  <div class="col-sm-6">
	    <div class="cont1">
	       <div class="you">
	         <form name="Search_You" action="Search_You" method="post">
	         <center><h1>Search You</h1></center><br><br><br><br>
	         <input type="text" name="prn" style="height:30px; width:250px; border-radius:6px;"><br><br>
	         <button class="btn" type="submit" name="submit" value="Search">Search</button>
	         </form>
	       </div>
	    </div>
	  </div>
	</div>
</body>
</html>