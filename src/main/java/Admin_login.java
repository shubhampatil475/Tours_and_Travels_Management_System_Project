

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Servlet implementation class Admin_login
 */
public class Admin_login extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		 PrintWriter out=resp.getWriter();
			
			Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
			
			

			String Username=req.getParameter("Username");
			String Password=req.getParameter("Password");
			
			String event=req.getParameter("submit");
			
			out.println(Username);
			out.println(Password);
			
			out.println(event);
			
			
			
			if(event.equals("LOGIN"))
			{
				if(Username.equals("")||Password.equals(""))
				{
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('Somthing is Empty..')");
					 out.println("location='Admin_login.jsp'");
					 out.println("</script>");	
				}
				else
				{
					try
					{
						
						Connection cn=null;
					
						
						Class.forName("com.mysql.jdbc.Driver");
						  cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/tours_and_travels","root","root");
							Statement st=cn.createStatement();
						
						  String sql="select * from admin_signup where (username='"+Username+"' || email_id='"+Username+"') && Password='"+Password+"'";
						 
						  ResultSet rs=st.executeQuery(sql);
						  if(rs.next())
						  {
							  resp.setContentType("text/html");
	 							 out.println("<script type='text/javascript'>");
	 							 out.println("alert('Login Successfully')");
	 							 out.println("location='Admin_Home_Page.jsp'");
	 							 out.println("</script>");						  }
						  else
						  {
							  resp.setContentType("text/html");
	 							 out.println("<script type='text/javascript'>");
	 							 out.println("alert('Login UnSuccessfully')");
	 							 out.println("location='Admin_login.jsp'");
	 							 out.println("</script>");						  }
						
					}catch(Exception ex)
					{
						out.println(ex.toString());
					}
				}
			}
			
			if(event.equals("SIGNUP"))
			{
				resp.sendRedirect("Admin_signup.jsp");
			}

	}

}
