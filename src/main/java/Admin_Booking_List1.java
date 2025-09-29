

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
 * Servlet implementation class Admin_Booking_List1
 */
public class Admin_Booking_List1 extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out=resp.getWriter();
		
		
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		HttpSession session =req.getSession();
		
		
		String event=req.getParameter("submit");
		
		String user_id = req.getParameter("user_id");
		String book_id = req.getParameter("book_id");
		String Passenger_Name = req.getParameter("Passenger_Name");
		String package_name = req.getParameter("package_name");
		String contact = req.getParameter("contact");
		String email_id = req.getParameter("email_id");
		
		String Total_Amount = req.getParameter("Total_Amount");
		
		
		if(event.equals("Confirm"))
		{
			
			session.setAttribute("user_id",user_id);
			session.setAttribute("Passenger_Name",Passenger_Name);
			session.setAttribute("package_name",package_name);
			session.setAttribute("contact",contact);
			session.setAttribute("email_id",email_id);
			session.setAttribute("book_id",book_id);
			
		    resp.sendRedirect("manage_booking.jsp");
			
		}
		
		
		if(event.equals("Cancel"))
		{
			String update=db.update("update passenger_booking set status='Cancel Booking' where user_id='"+user_id+"' && book_id='"+book_id+"' ");
		    out.println(update);
		    resp.sendRedirect("Admin_Booking_List.jsp");
		}
		
		
		}
}
