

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
 * Servlet implementation class Feedback_Page
 */
public class Feedback_Page extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			
		 PrintWriter out=resp.getWriter();
			
			Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
			
			String Your_Name=req.getParameter("Your_Name");
			String Your_Email=req.getParameter("Your_Email");
			String Feedback=req.getParameter("Feedback");

			String event=req.getParameter("submit");
			
			out.println(Your_Name);
			out.println(Your_Email);
			out.println(Feedback);
			
			out.println(event);

			if(event.equals("Save Feedback"))
			{
				if(Your_Name.equals("")||Your_Email.equals("")||Feedback.equals(""))
				{
					
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('Something is Empty')");
					 out.println("location='Feedback_Page.jsp'");
					 out.println("</script>");
				}
				else
				{
					try
					{
						String insert=db.Insert("insert into feedback( Your_Name, Your_Email, Feedback)values('"+Your_Name+"','"+Your_Email+"','"+Feedback+"')");
						out.println(insert);
						
						resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Feedback Recived Successfully')");
						 out.println("location='Admin_Home_Page.jsp'");
						 out.println("</script>");
					}catch(Exception ex)
					{
						
						
						resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Record Inserted UnSuccessfully')");
						 out.println("location='Feedback_Page.jsp'");
						 out.println("</script>");					
						
					}
				}
			}
				
			}

			
		


			
		}


