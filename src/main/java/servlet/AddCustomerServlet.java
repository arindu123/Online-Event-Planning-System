package servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import services.UserDao;


@WebServlet("/AddCustomerServlet")
public class AddCustomerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		PrintWriter out=response.getWriter();
		response.setContentType("text/html");
		
		String uName =request.getParameter("uName");
		String uEmail =request.getParameter("uEmail");
		String uPhone =request.getParameter("uPhone");
		String uPassword =request.getParameter("uPassword");
		String uConfPssword =request.getParameter("uConfPassword");
		String uRole ="Customer";
		
		boolean isTrue;
		isTrue = UserDao.insertCustomer(uName, uEmail, uPhone, uPassword, uRole);
		
		if(isTrue) {
			
					
			RequestDispatcher dis1=request.getRequestDispatcher("login.jsp");
			dis1.forward(request, response);
			
		}
		else {
			
			out.println("<script type='text/javascript'>");
			out.println("alert('Your already have a account with this email');");
			out.println("location='createAccount.jsp'");
			out.println("</script>");
		}
		
		
		
	}

}
