package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.User;
import services.UserDao;


@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String action = request.getParameter("action");
        
        
        if(action.equals("update")) {
        	
        	String uName = request.getParameter("name");
            String uEmail = request.getParameter("uEmail");
            String uPhone = request.getParameter("uPhone");
            String uPassword = request.getParameter("uPassword");
            String uId=request.getParameter("uId");
            
            boolean isTrue;
            
            //System.out.println("Id is : "+id);
            isTrue=UserDao.updateUser(uId,uName, uEmail, uPhone, uPassword);
            
            
        
            if(isTrue) {
            	
            	List<User> u2 = UserDao.getUserById(uId);
            	
            	request.setAttribute("u1", u2);
            	request.setAttribute("status", "success");
            	RequestDispatcher dis2=request.getRequestDispatcher("profile.jsp");
    			dis2.forward(request, response);
            	
    			
            }
            else {
            	
            	request.setAttribute("status", "updateFail");
            	RequestDispatcher dis2=request.getRequestDispatcher("error.jsp");
    			dis2.forward(request, response);
            	
            }
        	
        	
        }
        if(action.equals("delete")) {
        	 String id=request.getParameter("id");
        	 
        	 
        	 
        	 
        	 boolean isTrue= false;
        	 isTrue=UserDao.deleteUser(id);
        	 
        	 if(isTrue) {
        		 response.sendRedirect("home.jsp?status=delete_success");
        		 
        	 }
        	 
        	 else {
        		 
        		 response.sendRedirect("error.jsp?status=delete_failed");
        		 
        	 }
        	
        	
        }
		
		
		
	}

}
