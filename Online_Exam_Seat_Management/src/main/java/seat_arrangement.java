

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;

/**
 * Servlet implementation class seat_arrangement
 */
public class seat_arrangement extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    
	    out.println(result);

	    String Seat_Id = req.getParameter("seat_id");
        String Department = req.getParameter("department");
        String Year = req.getParameter("year");
        String Semester = req.getParameter("semester");
        String Start_PRN = req.getParameter("s_prn");
        String End_PRN = req.getParameter("e_prn");
        String Subject = req.getParameter("subject");
        String Classroom_No = req.getParameter("class_no");
        String Date = req.getParameter("date");
        String Time = req.getParameter("time");
        String event = req.getParameter("submit");
       
        out.println(Seat_Id);
        out.println(Department);
        out.println(Year);
        out.println(Semester);
        out.println(Start_PRN);
        out.println(End_PRN);
        out.println(Subject);
        out.println(Classroom_No);
        out.println(Date);
        out.println(Time);
        
        
        
	        if(event.equals("Add"))
	        {
			        if(Seat_Id.equals("") || Department.equals("") || Year.equals("") || Semester.equals("") || Start_PRN.equals("") || End_PRN.equals("") || Subject.equals("") || Classroom_No.equals("") || Date.equals("") || Time.equals(""))
			        {
			        resp.setContentType("text/html");
			        out.println("<script type=\"text/javascript\">");
			        out.println("alert('Some Fields are Empty');"); 
			        out.println("location='Student_Seating_Arrangement.jsp'");  
			        out.println("</script>");    
			        }
			        else
			        {
			        try
			        {
			        	          	
			        	  String sql ="insert into seat_arrangement (SEAT_ID, DEPARTMENT, YEAR, SEMESTER, START_PRN, END_PRN, SUBJECT, CLASSROOM_NO, DATE, TIME) values ('"+Seat_Id+"', '"+Department+"', '"+Year+"','"+Semester+"','"+Start_PRN+"','"+End_PRN+"','"+Subject+"','"+Classroom_No+"','"+Date+"','"+Time+"')";
			        	  String insert = db.Insert(sql);
			        	  out.println(insert);
			        
			       
					      resp.setContentType("text/html");
					      out.println("<script type=\"text/javascript\">");
					      out.println("alert('Add Successful');");
					      out.println("location='Student_Seating_Arrangement.jsp';");
					      out.println("</script>");
			       
			        }
			        catch(Exception ex)
			        {
			        out.println(ex.toString());
			        }
		   }
       }  
	        
	        if(event.equals("Update"))
	        {
		        if(Seat_Id.equals("") || Department.equals("") || Year.equals("") || Semester.equals("") || Start_PRN.equals("") || End_PRN.equals("") || Subject.equals("") || Classroom_No.equals("") || Date.equals("") || Time.equals(""))
		        {
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('Some Fields are Empty'"); 
		        out.println("location='Student_Seating_Arrangement.jsp'");  
		        out.println("</script>");    
		        }
		        else
		        {
		        try
		        {
		        	          	
		        	  String sql ="update seat_arrangement set SEAT_ID='"+Seat_Id+"', DEPARTMENT='"+Department+"', YEAR='"+Year+"', SEMESTER='"+Semester+"', START_PRN='"+Start_PRN+"', END_PRN='"+End_PRN+"', SUBJECT='"+Subject+"', CLASSROOM_NO='"+Classroom_No+"', DATE='"+Date+"', TIME='"+Time+"' where SEAT_ID='"+Seat_Id+"'";
		        	  String update = db.update(sql);
		        	  out.println(update);
		        
		       
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('update Successful');");
		        out.println("location='Student_Seating_Arrangement.jsp';");
		        out.println("</script>");
		       
		        }
		        catch(Exception ex)
		        {
		        out.println(ex.toString());
		        }
	        }
        }  
	        
	        if(event.equals("Delete"))
	        {
		        if(Seat_Id.equals(""))
		        {
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('Some Fields are Empty'"); 
		        out.println("location='Student_Seating_Arrangement.jsp'");  
		        out.println("</script>");    
		        }
		        else
		        {
		        try
		        {
		        	          	
		        	  String sql ="delete from seat_arrangement where SEAT_ID='"+Seat_Id+"'";
		        	  String delete = db.delete(sql);
		        	  out.println(delete);
		        
		       
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('delete Successful');");
		        out.println("location='Student_Seating_Arrangement.jsp';");
		        out.println("</script>");
		       
		        }
		        catch(Exception ex)
		        {
		        out.println(ex.toString());
		        }
	        }
        } 
   }
}
