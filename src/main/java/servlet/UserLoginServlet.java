package servlet;
import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.User;
import services.UserDao;
@WebServlet("/UserLoginServlet")
public class UserLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
   
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String uEmail = request.getParameter("uEmail");
        String uPassword = request.getParameter("uPassword");
        try {
            List<User> u1 = UserDao.validateUser(uEmail, uPassword);
            if (u1 != null && !u1.isEmpty()) {
            	
                String role = u1.get(0).getuRole();
                
                int id = u1.get(0).getuId();
                
                HttpSession session = request.getSession();
                session.setAttribute("userId", id);
                session.setAttribute("userRole", role);
                
                // Pass user info to the destination page
                request.setAttribute("u1", u1);
                session.setAttribute("userName", u1.get(0).getuName());
                
                // Set a flag for the JSP to know if the user is an admin
                session.setAttribute("isAdmin", role.equals("Admin"));
                
                // Forward to the appropriate page based on role
                if ("Admin".equalsIgnoreCase(role)){
                    System.out.println("You are an Admin");
                    RequestDispatcher dis = request.getRequestDispatcher("ViewPackagesServlet");
                    dis.forward(request, response);
                } else {
                    System.out.println("You are a Customer");
                    RequestDispatcher dis = request.getRequestDispatcher("Home.jsp");
                    dis.forward(request, response);
                }
            } else {
                // Invalid credentials: back to login with error
            	System.out.println("Error");
                request.setAttribute("errorMessage", "Invalid email or password");
                RequestDispatcher dis = request.getRequestDispatcher("login.jsp");
                dis.forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            // Optional: show error page or forward with error
            request.setAttribute("errorMessage", "Internal server error");
            RequestDispatcher dis = request.getRequestDispatcher("error.jsp");
            dis.forward(request, response);
        }
    }
}