

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ConnectionBuilder;
import java.sql.Statement;

/**
 * Servlet implementation class user_signup
 */
public class user_signup extends HttpServlet {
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
		String pnoneno=req.getParameter("pnoneno");
		String email_id=req.getParameter("email_id");
		String date=req.getParameter("date");
		String gender=req.getParameter("gender");
		String pass=req.getParameter("pass");
		String cpass=req.getParameter("cpass");
		
		String event=req.getParameter("submit");
		
		
		out.println(username);
		out.println(address);
		out.println(pnoneno);
		out.println(email_id);
		out.println(date);
		out.println(gender);
		out.println(pass);
		out.println(cpass);
		out.println(event);

		if(event.equals("SIGNUP"))
		{
			if(username.equals("")||address.equals("")||pnoneno.equals("")||email_id.equals("")||date.equals("")||gender.equals("")||pass.equals("")||cpass.equals(""))
			{
				resp.setContentType("text/html");
				 out.println("<script type='text/javascript'>");
				 out.println("alert('Somthing is Empty..')");
				 out.println("location='user_signup.jsp'");
				 out.println("</script>");
			}
			else
			{
				try
				{
					String insert=db.Insert("insert into user_signup(username, address, pnoneno, email_id, date, gender, pass, cpass)values('"+username+"','"+address+"','"+pnoneno+"','"+email_id+"','"+date+"','"+gender+"','"+pass+"','"+cpass+"')");
					out.println(insert);
					
					 resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('SignUp Successfully')");
						 out.println("location='home_page.jsp'");
						 out.println("</script>");
						 
				}catch(Exception ex)
				{

					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('SignUp UnSuccessfully')");
					 out.println("location='user_signup.jsp'");
					 out.println("</script>");
				
				}
			}
		}
		if(event.equals("Login"))
		{
			resp.sendRedirect("user_login.jsp");
		}
		
			
		}
	
}
