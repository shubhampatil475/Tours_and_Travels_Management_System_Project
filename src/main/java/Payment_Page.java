

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ConnectionBuilder;
import java.sql.Statement;

/**
 * Servlet implementation class Payment_Page
 */
public class Payment_Page extends HttpServlet {
    Connection cn=null;
	Statement st=null;
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
         PrintWriter out=resp.getWriter();
         
         HttpSession session=req.getSession();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
			
		String Full_name=req.getParameter("Full_name");
		String Email=req.getParameter("Email");
		String Address=req.getParameter("Address");
        String Credit_card_number=req.getParameter("Credit_card_number");
		String City=req.getParameter("City");
		String Exp_month=req.getParameter("Exp_month");
		String State=req.getParameter("State");
		String  Exp_year=req.getParameter("Exp_year");
		String Zip_code=req.getParameter("Zip_code");
		String CVV=req.getParameter("CVV");

		String event=req.getParameter("submit");
		
		out.println(Full_name);
		out.println(Email);
		out.println(Address);
		out.println(Credit_card_number);
		out.println(City);
		out.println(Exp_month);
		out.println(State);
		out.println(Exp_year);
		out.println(Zip_code);
		out.println(CVV);
		out.println(event);
		
		
		if(event.equals("Pay"))
		{
			if(Full_name.equals("")||Email.equals("")||Address.equals("")||Credit_card_number.equals("")||City.equals("")||Exp_month.equals("")||State.equals("")||Exp_year.equals("")||Zip_code.equals("")||CVV.equals(""))
	     	{
		    	
		    	resp.setContentType("text/html");
				 out.println("<script type='text/javascript'>");
				 out.println("alert('Something is Empty')");
				 out.println("location='Payment_Page.jsp'");
				 out.println("</script>");
		    }
			else
			{
				try
				{
				String insert=db.Insert("insert into payment_page(user_id,Full_name,Email, Address, Credit_Card_Number, City, Exp_month, State, Exp_year, Zip_code, CVV, Amount)values('"+session.getAttribute("id")+"','"+Full_name+"','"+Email+"','"+Address+"','"+Credit_card_number+"','"+City+"','"+Exp_month+"','"+State+"','"+Exp_year+"','"+Zip_code+"','"+CVV+"','"+"234"+"')");
				out.println(insert);
				
				
				String insert1=db.Insert("insert into passenger_booking(user_id, Passenger_Name, address, Adhar_Id, date, email_id, package_name, total_days, amount, no_of_pass, Total_Amount,contact,status)values('"+session.getAttribute("user_id")+"','"+session.getAttribute("Passenger_Name")+"','"+session.getAttribute("address")+"','"+session.getAttribute("Adhar_Id")+"','"+session.getAttribute("date")+"','"+session.getAttribute("email_id")+"','"+session.getAttribute("package_name")+"','"+session.getAttribute("total_days")+"','"+session.getAttribute("amount")+"','"+session.getAttribute("no_of_pass")+"','"+session.getAttribute("Total_Amount")+"','"+session.getAttribute("pnoneno")+"','Confirm Booking')");
				out.println(insert1);
				
				resp.setContentType("text/html");
				 out.println("<script type='text/javascript'>");
				 out.println("alert('Record Inserted Successfully')");
				 out.println("location='home_page.jsp'");
				 out.println("</script>");
				 
				
				}catch(Exception ex)
				{
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('Record Inserted Successfully')");
					 out.println("location='Payment_Page.jsp'");
					 out.println("</script>");
					 
			  }
			}
			
		}

		if(event.equals(" "))
		{
			resp.sendRedirect("passenger_booking.jsp");
		}
		}
}


