

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

/**
 * Servlet implementation class admin_login
 */
public class admin_login extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		    HttpSession session = req.getSession();
		    PrintWriter out = resp.getWriter();
		    Database db = new Database();
		    String result = db.Connectdb();
		    out.println(result);

	String Admin = req.getParameter("user_name");
	String Password = req.getParameter("password");
	String event = req.getParameter("submit");
	out.println(Admin);
	out.println(Password);
	
	if(event.equals("Login"))
	{
		if(Admin.equals("")||Password.equals(""))
		{

			resp.setContentType("text/html");
			 out.println("<script type=\"text/javascript\"> alert('Some Fields are Empty'); location='admin_login.jsp';</script>");
	     }
	
	else
	{
		if(Admin.equals("Manoj")&& Password.equals("Manoj@123"))
		{
			resp.setContentType("text/html");
		out.println("<script type=\"text/javascript\">  location='Admin_branch_choice.jsp'; </script>");
		}
		else
		{
			resp.setContentType("text/html");
			 out.println("<script type=\"text/javascript\"> alert('please enter correct information'); location='admin_login.jsp';</script>");
		}
	   }
	  }
     }
	}
