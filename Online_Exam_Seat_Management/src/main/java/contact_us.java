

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
 * Servlet implementation class contact_us
 */
public class contact_us extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    out.println(result);
	    
	    String Name = req.getParameter("name");
        String Email = req.getParameter("email_id");
        String Message = req.getParameter("message");
        String event = req.getParameter("submit");
        
        out.println(Name);
        out.println(Email);
        out.println(Message);
        
        if(event.equals("Submit"))
        {
	        if(Name.equals("") || Email.equals("") || Message.equals(""))
	        {
	        resp.setContentType("text/html");
	        out.println("<script type=\"text/javascript\">");
	        out.println("alert('Some Fields are Empty');"); 
	        out.println("location='Contact_Us.jsp'");  
	        out.println("</script>");    
	        }
	        else
	        {
	        try
	        {
	        	          	
	        	  String sql ="insert into contact_us (NAME, EMAIL, MESSAGE) values ('"+Name+"', '"+Email+"', '"+Message+"')";
	        	  String insert = db.Insert(sql);
	        	  out.println(insert);
	        
	       
	        resp.setContentType("text/html");
	        out.println("<script type=\"text/javascript\">");
	        out.println("alert('submit Successful');");
	        out.println("location='Contact_Us.jsp';");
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
