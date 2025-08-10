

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
 * Servlet implementation class Search_You
 */
public class Search_You extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    
	    out.println(result);
	    
	    String PRN = req.getParameter("prn");
	    
        String event = req.getParameter("submit");
        
        out.println(PRN);
        
        
        
        if(event.equals("Search"))
        { 
        	out.println(PRN);
        	
	        if(PRN.equals(""))
	        {
			        resp.setContentType("text/html");
			        out.println("<script type=\"text/javascript\">");
			        out.println("alert('Some Fields are Empty');"); 
			        out.println("location='Student_Search.jsp'");  
			        out.println("</script>");    
	        }
	          else
	           {
			        try
			        {
			        	
			        	 session.setAttribute("PRN", PRN);
			             resp.sendRedirect("Display_Info.jsp");
			             
			        }
			        catch(Exception ex)
			        {
			        	out.println(ex.toString());
			        }
	           }
         }  
       }
        
	}


