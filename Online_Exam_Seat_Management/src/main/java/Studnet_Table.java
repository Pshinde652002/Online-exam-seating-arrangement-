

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
 * Servlet implementation class Studnet_Table
 */
public class Studnet_Table extends HttpServlet {
	

	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    
	    out.println(result);
	    
	    String STU_ID = req.getParameter("STU_ID");
	    String ROLL_NO = req.getParameter("ROLL_NO");
	    String PRN = req.getParameter("PRN");
	    String STU_NAME = req.getParameter("STU_NAME");
	    String PHONE_NO = req.getParameter("PHONE_NO");
	    String EMAIL = req.getParameter("EMAIL");
	    String BRANCH_NAME = req.getParameter("BRANCH_NAME");
	    String YEAR = req.getParameter("YEAR");
	    String SEMESTER = req.getParameter("SEMESTER");
	    
	    String event = req.getParameter("submit");
	    
	    
	    if(event.equals("update"))
	    {
	    	session.setAttribute("STU_ID", STU_ID);
	    	session.setAttribute("ROLL_NO", ROLL_NO);
	    	session.setAttribute("PRN", PRN);
	    	session.setAttribute("STU_NAME", STU_NAME);
	    	session.setAttribute("PHONE_NO", PHONE_NO);
	    	session.setAttribute("EMAIL", EMAIL);
	    	session.setAttribute("BRANCH_NAME", BRANCH_NAME);
	    	session.setAttribute("YEAR", YEAR);
	    	session.setAttribute("SEMESTER", SEMESTER);
	    	resp.sendRedirect("Student_Update.jsp");
	    }
	     
	}

}
