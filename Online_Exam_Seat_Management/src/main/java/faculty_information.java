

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
 * Servlet implementation class faculty_information
 */
public class faculty_information extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    
	    out.println(result);

        String Faculty_id = req.getParameter("faculty_id");
        String Faculty_Name = req.getParameter("faculty_name");
        String Classroom_No = req.getParameter("classroom_no");
        String Department = req.getParameter("branch");
        String Phone_No = req.getParameter("phone_no");
        String Email = req.getParameter("email");
        String Date = req.getParameter("date");
        String Time = req.getParameter("time");
        String event = req.getParameter("submit");
       
        out.println(Faculty_id);
        out.println(Faculty_Name);
        out.println(Classroom_No);
        out.println(Department);
        out.println(Phone_No);
        out.println(Email);
        out.println(Date);
        out.println(Time);
        
	        if(event.equals("Add"))
	        {
			        if(Faculty_id.equals("") || Faculty_Name.equals("") || Classroom_No.equals("") || Department.equals("") || Phone_No.equals("") || Email.equals("") || Date.equals("") || Time.equals(""))
			        {
			        resp.setContentType("text/html");
			        out.println("<script type=\"text/javascript\">");
			        out.println("alert('Some Fields are Empty');"); 
			        out.println("location='faculty_information.jsp'");  
			        out.println("</script>");    
			        }
			        else
			        {
			        try
			        {
			        	          	
			        	  String sql ="insert into faculty_info (FACULTY_ID, FACULTY_NAME, CLASSROOM_NO, DEPARTMENT, PHONE_NO, EMAIL, DATE, TIME) values ('"+Faculty_id+"', '"+Faculty_Name+"','"+Classroom_No+"','"+Department+"','"+Phone_No+"','"+Email+"','"+Date+"','"+Time+"')";
			        	  String insert = db.Insert(sql);
			        	  out.println(insert);
			        
			        	  Mailer.send(Email,"Regarding Seat Arrangement", "Hii Mr/Mrs. " +Faculty_Name+ " you have been assigned to the class room "+Classroom_No+ " on "+Date+" at "+Time );
			        	  
					      resp.setContentType("text/html");
					      out.println("<script type=\"text/javascript\">");
					      out.println("alert('Add Successful');");
					      out.println("location='faculty_Information.jsp'");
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
		        if(Faculty_id.equals("") || Faculty_Name.equals("") || Classroom_No.equals("") || Department.equals("") || Phone_No.equals("") || Email.equals("") || Date.equals("") || Time.equals(""))
		        {
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('Some Fields are Empty'"); 
		        out.println("location='faculty_Information.jsp'");  
		        out.println("</script>");    
		        }
		        else
		        {
		        try
		        {
		        	          	
		        	  String sql ="update faculty_info set FACULTY_ID='"+Faculty_id+"', FACULTY_NAME='"+Faculty_Name+"', CLASSROOM_NO='"+Classroom_No+"', DEPARTMENT='"+Department+"', PHONE_NO='"+Phone_No+"', EMAIL='"+Email+"', DATE='"+Date+"', TIME='"+Time+"' where FACULTY_ID='"+Faculty_id+"'";
		        	  String update = db.update(sql);
		        	  out.println(update);
		        
		       
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('update Successful');");
		        out.println("location='faculty_Information.jsp'");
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
		        if(Faculty_id.equals(""))
		        {
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('Some Fields are Empty'"); 
		        out.println("location='faculty_Information.jsp'");  
		        out.println("</script>");    
		        }
		        else
		        {
		        try
		        {
		        	          	
		        	  String sql ="delete from faculty_info where FACULTY_ID='"+Faculty_id+"'";
		        	  String delete = db.delete(sql);
		        	  out.println(delete);
		        
		       
		        resp.setContentType("text/html");
		        out.println("<script type=\"text/javascript\">");
		        out.println("alert('delete Successful');");
		        out.println("location='faculty_Information.jsp'");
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
