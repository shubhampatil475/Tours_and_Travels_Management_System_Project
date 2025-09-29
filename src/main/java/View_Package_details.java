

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
 * Servlet implementation class View_Package_details
 */
public class View_Package_details extends HttpServlet {
	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
         
		PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		

		HttpSession session=req.getSession();
		
		String addid=req.getParameter("addid");
		String Package_Name=req.getParameter("Package_Name");
		String Duration=req.getParameter("Duration");
		String Amount=req.getParameter("Amount");
		String event=req.getParameter("submit");
		
		
		if(event.equals("Book Now"))
		{
			session.setAttribute("addid", addid);
			session.setAttribute("Package_Name", Package_Name);
			session.setAttribute("Duration", Duration);
			session.setAttribute("Amount", Amount);
		
			resp.sendRedirect("passenger_booking.jsp");
		}
		
	
		
		

		}
}
