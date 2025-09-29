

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
 * Servlet implementation class add_package
 */
public class add_package extends HttpServlet {
	
	Connection cn=null;
	Statement st=null;
	@Override
		protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			
		 PrintWriter out=resp.getWriter();
			
			Database db=new Database();
			String result=db.Connectdb();
			out.println(result);
			
			String Package_Name=req.getParameter("Package_Name");
			String image=req.getParameter("image");
			String Duration=req.getParameter("Duration");
			String Amount=req.getParameter("Amount");
			String Servises1=req.getParameter("Servises1");
			String Servises2=req.getParameter("Servises2");
			String Servises3=req.getParameter("Servises3");
			String Hotels_Name1=req.getParameter("Hotels_Name1");
			String Hotels_Name2=req.getParameter("Hotels_Name2");
			String Hotels_Name3=req.getParameter("Hotels_Name3");
			String image1=req.getParameter("image1");
			String image2=req.getParameter("image2");
			String image3=req.getParameter("image3");
			String image4=req.getParameter("image4");

			
			String event=req.getParameter("submit");
			
			out.println(Package_Name);
			out.println(image);
			out.println(Duration);
			out.println(Amount);
			out.println(Servises1);
			out.println(Servises2);
			out.println(Servises3);
			out.println(Hotels_Name1);
			out.println(Hotels_Name2);
			out.println(Hotels_Name3);
			out.println(image1);
			out.println(image2);
			out.println(image3);
			out.println(image4);
			out.println(event);
			
					
			if(event.equals("Add"))
			{
				if(Package_Name.equals("")||image.equals("")||Duration.equals("")||Amount.equals("")||Servises1.equals("")||Servises2.equals("")||Servises3.equals("")||Hotels_Name1.equals("")||Hotels_Name2.equals("")||Hotels_Name3.equals(""))
				{
					resp.setContentType("text/html");
					 out.println("<script type='text/javascript'>");
					 out.println("alert('Something is Empty')");
					 out.println("location='add_package.jsp'");
					 out.println("</script>");
				}
				else
				{
					try
					{
						String insert=db.Insert("insert into add_package( Package_Name, Duration, Amount, Servises1, Servises2, Servises3, Hotels_Name1, Hotels_Name2, Hotels_Name3,image1,image2,image3,image4,image5)values('"+Package_Name+"','"+Duration+"','"+Amount+"','"+Servises1+"','"+Servises2+"','"+Servises3+"','"+Hotels_Name1+"','"+Hotels_Name2+"','"+Hotels_Name3+"','"+image+"','"+image1+"','"+image2+"','"+image3+"','"+image4+"')");
						out.println(insert);
						
						resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Data Inserted Successfully')");
						 out.println("location='Admin_Package_List.jsp'");
						 out.println("</script>");
						
						
						
					}catch(Exception ex)
					{
						out.println(ex.toString());
						
						resp.setContentType("text/html");
						 out.println("<script type='text/javascript'>");
						 out.println("alert('Data Inserted UnSuccessfully')");
						 out.println("location='add_package.jsp'");
						 out.println("</script>");					
						
					}
				}
			}
				
			}

		}


