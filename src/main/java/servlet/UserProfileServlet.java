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

@WebServlet("/UserProfileServlet")
public class UserProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);

        // Check if user is logged in
        if (session != null && session.getAttribute("userId") != null) {
            int userId = (Integer) session.getAttribute("userId");

            try {
                // Retrieve fresh user data from database
                List<User> userData = UserDao.getUserById(String.valueOf(userId));

                if (userData != null && !userData.isEmpty()) {
                    // Set user data for profile page
                    request.setAttribute("u1", userData);

                    // Forward to profile page
                    RequestDispatcher dis = request.getRequestDispatcher("profile.jsp");
                    dis.forward(request, response);
                } else {
                    // User not found in database
                    response.sendRedirect("login.jsp?loginRequired=true");
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("errorMessage", "Error retrieving user data");
                RequestDispatcher dis = request.getRequestDispatcher("error.jsp");
                dis.forward(request, response);
            }
        } else {
            // User not logged in, redirect to login
            response.sendRedirect("login.jsp?loginRequired=true");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        // Check if user is logged in
        if (session != null && session.getAttribute("userId") != null) {
            String action = request.getParameter("action");
            String id = request.getParameter("id");
            
            boolean isSuccess = false;
            
            if ("update".equals(action)) {
                // Get form data
                String name = request.getParameter("name");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String password = request.getParameter("password");
                
                // Update user profile
                try {
                    isSuccess = UserDao.updateUser(id, name, email, phone, password);
                    
                    if (isSuccess) {
                        // If update successful, set status attribute and forward to profile page
                        request.setAttribute("status", "success");
                    } else {
                        request.setAttribute("status", "failed");
                    }
                    
                    // Redirect to profile page to show updated data
                    response.sendRedirect("UserProfileServlet");
                    
                } catch (Exception e) {
                    e.printStackTrace();
                    request.setAttribute("errorMessage", "Error updating user profile");
                    RequestDispatcher dis = request.getRequestDispatcher("error.jsp");
                    dis.forward(request, response);
                }
                
            } else if ("delete".equals(action)) {
                // Delete user account
                try {
                    isSuccess = UserDao.deleteUser(id);
                    
                    if (isSuccess) {
                        // If delete successful, invalidate session and redirect to login
                        session.invalidate();
                        response.sendRedirect("login.jsp?deleted=true");
                    } else {
                        request.setAttribute("status", "deleteFailed");
                        response.sendRedirect("UserProfileServlet");
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    request.setAttribute("errorMessage", "Error deleting user account");
                    RequestDispatcher dis = request.getRequestDispatcher("error.jsp");
                    dis.forward(request, response);
                }
            }
        } else {
            // User not logged in, redirect to login
            response.sendRedirect("login.jsp?loginRequired=true");
        }
    }
}