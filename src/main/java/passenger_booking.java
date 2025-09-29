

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
 * Servlet implementation class passenger_booking
 */
public class passenger_booking extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 
		PrintWriter out=resp.getWriter();
			
			Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
			
			HttpSession session=req.getSession();
			
			String Passenger_Name=req.getParameter("Passenger_Name");
			String address=req.getParameter("address");
			String Adhar_Id=req.getParameter("Adhar_Id");
			String date=req.getParameter("date");
			String email_id=req.getParameter("email_id");
			String package_name=req.getParameter("package_name");
			String total_days=req.getParameter("total_days");
			String amount=req.getParameter("amount");
			String no_of_pass=req.getParameter("no_of_pass");
			String Total_Amount=req.getParameter("Total_Amount");


			String event=req.getParameter("submit");
			
			
			out.println(Passenger_Name);
			out.println(address);
			out.println(Adhar_Id);
			out.println(date);
			out.println(email_id);
			out.println(package_name);
			out.println(total_days);
			out.println(amount);
			out.println(no_of_pass);
			out.println(Total_Amount);
			out.println(event);

							
			if(event.equals("Book Now"))
			{
				if(Passenger_Name.equals("")||address.equals("")||Adhar_Id.equals("")||date.equals("")||email_id.equals("")||package_name.equals("")||total_days.equals("")||amount.equals("")||no_of_pass.equals("")||Total_Amount.equals(""))
				{
					
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('Something is Empty')");
					 out.println("location='passenger_booking.jsp'");
					 out.println("</script>");					
				}
				else
				{
					try
					{
						
						session.setAttribute("Passenger_Name", Passenger_Name);
						session.setAttribute("address", address);
						session.setAttribute("Adhar_Id", Adhar_Id);
						session.setAttribute("date", date);
						session.setAttribute("email_id", email_id);
						session.setAttribute("package_name", package_name);
						session.setAttribute("total_days", total_days);
						session.setAttribute("amount", amount);
						session.setAttribute("no_of_pass", no_of_pass);
						session.setAttribute("Total_Amount", Total_Amount);
						
						
				    	resp.sendRedirect("Payment_Page.jsp");
						
						
					}catch(Exception ex)
					{
						out.println(ex.toString());
						
						resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Record Inserted UnSuccessfully')");
						 out.println("location='passenger_booking.jsp'");
						 out.println("</script>");					
						
					}
				}
			}
			
			if(event.equals("Back"))
			{
				resp.sendRedirect("View_Package_details.jsp");
			}
			}
		
		}


