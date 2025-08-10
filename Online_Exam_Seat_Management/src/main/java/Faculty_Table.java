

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
 * Servlet implementation class Faculty_Table
 */
public class Faculty_Table extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    
	    out.println(result);
	    
	    String FACULTY_ID = req.getParameter("FACULTY_ID");
	    String FACULTY_NAME = req.getParameter("FACULTY_NAME");
	    String CLASSROOM_NO = req.getParameter("CLASSROOM_NO");
	    String DEPARTMENT = req.getParameter("DEPARTMENT");
	    String PHONE_NO = req.getParameter("PHONE_NO");
	    String EMAIL = req.getParameter("EMAIL");
	    String DATE = req.getParameter("DATE");
	    String TIME = req.getParameter("TIME");
	    
	    
	    String event = req.getParameter("submit");
	    
	    
	    if(event.equals("update"))
	    {
	    	session.setAttribute("FACULTY_ID", FACULTY_ID);
	    	session.setAttribute("FACULTY_NAME", FACULTY_NAME);
	    	session.setAttribute("CLASSROOM_NO", CLASSROOM_NO);
	    	session.setAttribute("DEPARTMENT", DEPARTMENT);
	    	session.setAttribute("PHONE_NO", PHONE_NO);
	    	session.setAttribute("EMAIL", EMAIL);
	    	session.setAttribute("DATE", DATE);
	    	session.setAttribute("TIME", TIME);
	    	
	    	resp.sendRedirect("Faculty_Update.jsp");
	    }
	     
	}

}
