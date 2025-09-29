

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
 * Servlet implementation class forgot_password
 */
public class forgot_password extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			
		 PrintWriter out=resp.getWriter();
			
			Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
			
			String email=req.getParameter("email");

			String event=req.getParameter("submit");

			
              out.println(email);
			
			out.println(event);



		}

}
