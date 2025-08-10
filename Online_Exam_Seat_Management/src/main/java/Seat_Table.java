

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
 * Servlet implementation class Seat_Table
 */
public class Seat_Table extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    
	    out.println(result);
	    
//	    String SEAT_ID = req.getParameter("SEAT_ID");
//	    String DEPARTMENT = req.getParameter("DEPARTMENT");
//	    String YEAR = req.getParameter("YEAR");
//	    String SEMESTER = req.getParameter("SEMESTER");
//	    String START_PRN = req.getParameter("START_PRN");
//	    String END_PRN = req.getParameter("END_PRN");
//	    String SUBJECT = req.getParameter("SUBJECT");
//	    String TIME = req.getParameter("TIME");
	    
	    
	    
	    
	    
	     
	}

}
