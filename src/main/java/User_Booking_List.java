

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
 * Servlet implementation class User_Booking_List
 */
public class User_Booking_List extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		HttpSession session=req.getSession();
		
		String book_id = req.getParameter("book_id");
		String Passenger_Name = req.getParameter("Passenger_Name");
		String address = req.getParameter("address");
		String Adhar_Id = req.getParameter("Adhar_Id");
		String date = req.getParameter("date");
		String email_id = req.getParameter("email_id");
		String package_name = req.getParameter("package_name");
		String total_days = req.getParameter("total_days");
		String amount = req.getParameter("amount");
		String no_of_pass = req.getParameter("no_of_pass");
		String Total_Amount = req.getParameter("Total_Amount");


		
		
		
		String event=req.getParameter("submit");
		
		
		if(event.equals("Edit"))
		{
			
			session.setAttribute("book_id", book_id);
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
		    
			resp.sendRedirect("Edit_Booking.jsp");
		}
		
		if(event.equals("cancel"))
		{
			try
			{
				String update =db.update("update passenger_booking set status='canceled' where book_id = '"+book_id+"'  ");
				out.println(update);
				resp.sendRedirect("User_Cancel_Booking_List.jsp");
				
			}catch(Exception ex)
			{
				out.println(ex.toString());
			}
			
			 	
		}
		
	}
}
