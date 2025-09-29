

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
 * Servlet implementation class manage_booking
 */
public class manage_booking extends HttpServlet {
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
			String contact=req.getParameter("contact");
			String email_id=req.getParameter("email_id");
			String Package_Name=req.getParameter("Package_Name");
			String date=req.getParameter("date");
			String time=req.getParameter("time");
			

			String event=req.getParameter("submit");
			
			out.println(username);
			out.println(contact);
			out.println(email_id);
			out.println(Package_Name);
			out.println(date);
			out.println(time);
			
			out.println(event);

			
			if(event.equals("CONFIRM"))
			{
				if(username.equals("")||contact.equals("")||email_id.equals("")||Package_Name.equals("")||date.equals("")||time.equals(""))
				{
					
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('Something is Empty')");
					 out.println("location='manage_booking.jsp'");
					 out.println("</script>");
				}
				else
				{
					try
					{
						String insert=db.Insert("insert into manage_booking(username, contact, email_id, Package_Name, date, time)values('"+username+"','"+contact+"','"+email_id+"','"+Package_Name+"','"+date+"','"+time+"')");
						out.println(insert);
						
						String update=db.update("update passenger_booking set status='Confirm Booking' where user_id='"+session.getAttribute("user_id")+"' && book_id='"+session.getAttribute("book_id")+"' ");
					    out.println(update);
						
						resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Record Inserted Successfully')");
						 out.println("location='Admin_Booking_List.jsp'");
						 out.println("</script>");
						 
					}catch(Exception ex)
					
					{
						out.println(ex.toString());
						
						
						resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Record Inserted UnSuccessfully')");
						 out.println("location='manage_booking.jsp'");
						 out.println("</script>");					
						
					}
				}
			}
				
			}
		




		}


