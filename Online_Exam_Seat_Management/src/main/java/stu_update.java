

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
 * Servlet implementation class stu_update
 */
public class stu_update extends HttpServlet {
	Connection cn=null;
    Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
	    PrintWriter out = resp.getWriter();
	    Database db = new Database();
	    String result = db.Connectdb();
	    
	    out.println(result);
	    
	    String Stu_Id = req.getParameter("stu_id");
        String Roll_No = req.getParameter("roll_no");
        String PRN = req.getParameter("prn");
        String Student_Name = req.getParameter("student_name");
        String Phone_No = req.getParameter("phone_number");
        String Email_Id = req.getParameter("email_id");
        String Branch_Name = req.getParameter("branch");
        String Year = req.getParameter("year");
        String Sem = req.getParameter("sem");
        String event = req.getParameter("submit");
       
        out.println(Stu_Id);
        out.println(Roll_No);
        out.println(PRN);
        out.println(Student_Name);
        out.println(Phone_No);
        out.println(Email_Id);
        out.println(Branch_Name);
        out.println(Year);
        out.println(Sem);
        
        
        if(event.equals("Update"))
        {
	        if(Stu_Id.equals("") || Roll_No.equals("") || PRN.equals("") || Student_Name.equals("") || Phone_No.equals("") || Email_Id.equals("") || Branch_Name.equals("") || Year.equals("") || Sem.equals(""))
	        {
	        resp.setContentType("text/html");
	        out.println("<script type=\"text/javascript\">");
	        out.println("alert('Some Fields are Empty');"); 
	        out.println("location='Student_Update.jsp'");  
	        out.println("</script>");    
	        }
	        else
	        {
	        try
	        {
	        	          	
	        	  String sql ="update STU_INFO set STU_ID='"+Stu_Id+"', ROLL_NO='"+Roll_No+"', PRN='"+PRN+"', STU_NAME='"+Student_Name+"', PHONE_NO='"+Phone_No+"', EMAIL='"+Email_Id+"', BRANCH_NAME='"+Branch_Name+"', YEAR='"+Year+"', SEMESTER='"+Sem+"' where STU_ID='"+Stu_Id+"'";
	        	  String update = db.update(sql);
	        	  out.println(update);
	        
	       
	      resp.setContentType("text/html");
	        out.println("<script type=\"text/javascript\">");
	        out.println("alert('update Successful');");
	        out.println("location='Student_Update.jsp'");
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
	        if(Stu_Id.equals(""))
	        {
	        resp.setContentType("text/html");
	        out.println("<script type=\"text/javascript\">");
	        out.println("alert('Some Fields are Empty');"); 
	        out.println("location='Student_Upadte.jsp'");  
	        out.println("</script>");    
	        }
	        else
	        {
	        try
	        {
	        	          	
	        	  String sql ="delete from STU_INFO where STU_ID='"+Stu_Id+"'";
	        	  String delete = db.delete(sql);
	        	  out.println(delete);
	        
	       
	      resp.setContentType("text/html");
	        out.println("<script type=\"text/javascript\">");
	        out.println("alert('delete Successful');");
	        out.println("location='Student_Update.jsp'");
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
