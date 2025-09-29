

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
 * Servlet implementation class Admin_Package_List
 */
public class Admin_Package_List extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		String addid=req.getParameter("addid");
		String event=req.getParameter("submit");
		
		if(event.equals("Delete"))
		{
			String delete=db.delete("delete from add_package where addid='"+addid+" '");
			
			out.println(delete);
			resp.sendRedirect("Admin_Package_List.jsp");
		}
	}
}
