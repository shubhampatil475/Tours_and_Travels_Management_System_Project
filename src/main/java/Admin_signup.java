

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Statement;

/**
 * Servlet implementation class Admin_signup
 */
public class Admin_signup extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String username=req.getParameter("username");
		String address=req.getParameter("address");
		String contact_no=req.getParameter("contact_no");
		String email_id=req.getParameter("email_id");
		String Birth_Date=req.getParameter("Birth_Date");
		String Gender=req.getParameter("Gender");
		String Password=req.getParameter("Password");
		String Confirm_Password=req.getParameter("Confirm_Password");




		
		
		String event=req.getParameter("submit");
		
		
		
		out.println(username);
		out.println(address);
		out.println(contact_no);
		out.println(email_id);
		out.println(Birth_Date);
		out.println(Gender);
		out.println(Password);
		out.println(Confirm_Password);
		out.println(event);

		if(event.equals("SIGNUP"))
		{
			if(username.equals("")||address.equals("")||contact_no.equals("")||email_id.equals("")||Birth_Date.equals("")||Gender.equals("")||Password.equals("")||Confirm_Password.equals(""))
			{
				 resp.setContentType("text/html");
				 out.println("<script type='text/javascript'>");
				 out.println("alert('Something is Empty..')");
				 out.println("location='Admin_signup.jsp'");
				 out.println("</script>");
			}
			else
			{
				try
				{
					String insert=db.Insert("insert into admin_signup( username, address, contact_no, email_id, Birth_Date, Gender, Password, Confirm_Password)values('"+username+"','"+address+"','"+contact_no+"','"+email_id+"','"+Birth_Date+"','"+Gender+"','"+Password+"','"+Confirm_Password+"')");
					out.println(insert);
					
					 resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('SignUp Successfully')");
					 out.println("location='Admin_Home_Page.jsp'");
					 out.println("</script>");
					 
				}catch(Exception ex)
				{
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('SignUp UnSuccessfully')");
					 out.println("location='Admin_signup.jsp'");
					 out.println("</script>");
					 
								}
			}
		}
		
		if(event.equals("BACK"))
		{
			resp.sendRedirect("Admin_login.jsp");
		}
			
		}
	

		




		

	}

