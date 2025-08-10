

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
 * Servlet implementation class admin_branch_choice
 */
public class admin_branch_choice extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
			HttpSession session = req.getSession();
		    PrintWriter out = resp.getWriter();
		    Database db = new Database();
		    String result = db.Connectdb();
		    
		    out.println(result);
		    
		    String Branch_Name = req.getParameter("branch");
	        String Year = req.getParameter("year");
	        String Semester = req.getParameter("sem");
	        String Select_Form = req.getParameter("choice");
	        String event = req.getParameter("submit");
	        
	        out.println(Branch_Name);
	        out.println(Year);
	        out.println(Semester);
	        out.println(Select_Form);
	        
	        if(event.equals("Next"))
	        {
			        if( Branch_Name.equals("select_branch") || Year.equals("select_year") || Semester.equals("select_sem") )
			        {
					        resp.setContentType("text/html");
					        out.println("<script type=\"text/javascript\">");
					        out.println("alert('Some Fields are Empty')"); 
					        out.println("location='Admin_branch_choice.jsp'");  
					        out.println("</script>");    
			        }
			        else
			        {
					        try
					        {
					        	
					        	 session.setAttribute("Branch_Name", Branch_Name);
					        	 session.setAttribute("Year", Year);
					        	 session.setAttribute("Semester", Semester);
					        	 
					        	
					        	 if(Select_Form.equals("STUDENT INFORMATION"))      
					        	 {
					        		 resp.sendRedirect("Student_Info.jsp");
					        	 }
					        	 
					        	 if(Select_Form.equals("FACULTY INFORMATION"))      
					        	 {
					        		 resp.sendRedirect("faculty_Information.jsp");
					        	 }
					        	 
					        	 if(Select_Form.equals("SEAT ARRANGEMENT"))      
					        	 {
					        		 resp.sendRedirect("Student_Seating_Arrangement.jsp");
					        	 }
					        	 
					       
					        }
					        catch(Exception ex)
					        {
					        out.println(ex.toString());
					        }
			        }
       }  
	}

}
