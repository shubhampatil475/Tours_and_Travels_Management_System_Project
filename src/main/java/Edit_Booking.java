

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
 * Servlet implementation class Edit_Booking
 */
public class Edit_Booking extends HttpServlet {

	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			
		
         PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		HttpSession session = req.getSession();
		

		String event=req.getParameter("submit");
		
		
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
		
		
		
		if(event.equals("Book Now"))
		{
			String update=db.update("update passenger_booking set Passenger_Name='"+Passenger_Name+"', address='"+address+"', Adhar_Id='"+Adhar_Id+"' , date='"+date+"' , email_id='"+email_id+"', package_name='"+package_name+"', total_days='"+total_days+"', amount='"+amount+"', no_of_pass='"+no_of_pass+"', Total_Amount='"+Total_Amount+"' where book_id='"+session.getAttribute("book_id")+"' ");
			out.println(update);
			
			     resp.setContentType("text/html");
				 out.println("<script type='text/javascript'>");
				 out.println("alert('Booking Updated')");
				 out.println("location='User_Booking_List.jsp'");
				 out.println("</script>"); 
		}
		if(event.equals("Back"))
		{
			resp.sendRedirect("User_Booking_List.jsp");
		}
		}
		{
	}
	
	
 }







