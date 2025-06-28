package servlet;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import services.AddEventController;
import services.EventOperations;

@WebServlet("/AddPackageServlet")
public class AddPackageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	
    	HttpSession session = request.getSession(false); // do not create a new session

		if (session == null || session.getAttribute("userId") == null ) {
		    // Session is invalid or user not logged in
			response.sendRedirect("login.jsp?loginRequired=true");
		    return;
		}
		
		int userId = (Integer) session.getAttribute("userId");
    	
    	String eventType = request.getParameter("eventType");
        String packageName = request.getParameter("packageName");
        String month = request.getParameter("month");
        String seats = request.getParameter("seats");
        String price = request.getParameter("price");
        String venue = request.getParameter("venue");
       
        // Numeric validation for seats and price
        try {
            int seatsInt = Integer.parseInt(seats);
            double priceDouble = Double.parseDouble(price);
            
            if (seatsInt <= 0 || priceDouble <= 0) {
                throw new NumberFormatException(); // Handle negative values
            }
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Seats and Price must be positive numbers!");
            RequestDispatcher dis = request.getRequestDispatcher("AddEventPackages.jsp");
            dis.forward(request, response);
            return;
        }
        
        boolean isTrue;
        EventOperations eventOps = new AddEventController();
        isTrue = eventOps.insertData(eventType, packageName, month, seats, price, venue);
       
        if(isTrue == true) {
            String alertMessage = "Data Inserted Successfully";
            response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='ViewPackagesServlet'</script>");
        } 
        else {
        	// Show error (either month validation failed or DB insert failed)
            request.setAttribute("errorMessage", "Cannot add event package. Make sure the selected month is not in the past.");
            RequestDispatcher dis = request.getRequestDispatcher("AddEventPackages.jsp");
            dis.forward(request, response);        
        }
    }
}