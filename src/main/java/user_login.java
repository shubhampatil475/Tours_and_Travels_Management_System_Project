

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Servlet implementation class user_login
 */
public class user_login extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out=resp.getWriter();
			
			HttpSession session = req.getSession();
			Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
			
			String username=req.getParameter("username");
			String password=req.getParameter("password");

			String event=req.getParameter("submit");
			
			
			
			
			
			out.println(username);
			out.println(password);
			
			out.println(event);
			
			if(event.equals("Login"))
			{
				if(username.equals("")||password.equals(""))
				{
					out.println("Something is Empty");
				}
				else
				{
					try
					{
						
						Connection cn=null;
						
						
						Class.forName("com.mysql.jdbc.Driver");
					    cn=DriverManager.getConnection("jdbc:mysql://localhost:3306/tours_and_travels","root","root");
						Statement st=cn.createStatement();

						
						  String sql="select * from user_signup where username='"+username+"'&& pass='"+password+"'";
						  
						  ResultSet rs=st.executeQuery(sql);
                          if(rs.next())
						  {
                        	  
                        	
                        	 session.setAttribute("pnoneno", rs.getString("pnoneno"));  
                        	 session.setAttribute("user_id", rs.getString("id"));
 							 resp.setContentType("text/html");
 							 out.println("<script type='text/javascript'>");
 							 out.println("alert('Login Successfully')");
 							 out.println("location='home_page.jsp'");
 							 out.println("</script>");
 					
 							 
						  }
						  else
						  {

							  resp.setContentType("text/html");
	 							 out.println("<script type='text/javascript'>");
	 							 out.println("alert('Login UnSuccessfully')");
	 							 out.println("location='user_login.jsp'");
	 							 out.println("</script>");
	 					
						  }
						
					}catch(Exception ex)
					{
						out.println(ex.toString());
					}
				}
			}
				

	}


		}


