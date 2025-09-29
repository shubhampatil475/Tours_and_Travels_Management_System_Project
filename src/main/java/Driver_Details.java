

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
 * Servlet implementation class Driver_Details
 */
public class Driver_Details extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        PrintWriter out=resp.getWriter();
		
		Database db=new Database();
		String result=db.Connectdb();
		out.println(result);
		
		
		String Driver_ID=req.getParameter("Driver_ID");
		String Joining_Date=req.getParameter("Joining_Date");
		String Full_Name=req.getParameter("Full_Name");
		String License_No=req.getParameter("License_No");
		String address=req.getParameter("address");
		String License_type=req.getParameter("License_type");
		String Phone_No=req.getParameter("Phone_No");
		String License_Issue_Date=req.getParameter("License_Issue_Date");
		String Date_of_birth=req.getParameter("Date_of_birth");
		String Exprie_Date=req.getParameter("Exprie_Date");

		String event=req.getParameter("submit");
		
		out.println(Driver_ID);
		out.println(Joining_Date);
		out.println(Full_Name);
		out.println(License_No);
		out.println(address);
		out.println(License_type);
		out.println(Phone_No);
		out.println(License_Issue_Date);
		out.println(Date_of_birth);
		out.println(Exprie_Date);
		out.println(event);

		
		
		if(event.equals("Submit"))
		{
			if(Driver_ID.equals("")||Joining_Date.equals("")||Full_Name.equals("")||License_No.equals("")||address.equals("")||License_type.equals("")||Phone_No.equals("")||License_Issue_Date.equals("")||Date_of_birth.equals("")||Exprie_Date.equals(""))
			{
				out.println("Something is Empty");
			}
			else
			{
				try
				{
					String insert=db.Insert("insert into driver_details(Driver_ID, Joining_Date, Full_Name, License_No, address, Phone_No, License_Issue_Date, Date_of_birth, Exprie_Date,License_type)values('"+Driver_ID+"','"+Joining_Date+"','"+Full_Name+"','"+License_No+"','"+address+"','"+Phone_No+"','"+License_Issue_Date+"','"+Date_of_birth+"','"+Exprie_Date+"','"+License_type+"') ");
					out.println(insert);
					
					 resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Data Inserted Successfully')");
						 out.println("location='home_page.jsp'");
						 out.println("</script>");
				
				}catch(Exception ex)
				{
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('Data Inserted UnSuccessfully')");
					 out.println("location='Druver_Details.jsp'");
					 out.println("</script>");				}
			}
		}
			
		}

		}
	

