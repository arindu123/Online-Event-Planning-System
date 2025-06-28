package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import services.EventPaymentController;

@WebServlet("/PaymentInsertServlet")
public class PaymentInsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
		
	HttpSession session = request.getSession(false); // Use false to avoid creating a new session

	if (session == null || session.getAttribute("userId") == null) {
	    // User not logged in or session expired
	    response.sendRedirect("login.jsp"); // redirect to login	
	    return; // stop the method hear
	}

	int userId = (Integer) session.getAttribute("userId");
		
        String paymentMethod = request.getParameter("paymentMethod");
        String nameOnCard = request.getParameter("nameOnCard");    
        String creditCardNumber = request.getParameter("creditCardNumber").replaceAll("[^0-9]", ""); // Remove all non-digit characters
        String expMonth = request.getParameter("expMonth");
        String expYear = request.getParameter("expYear");
        String cvv = request.getParameter("cvv");
        
        // Validate credit card number length (16 digits)
        if (creditCardNumber.length() != 16) {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
            return;
        }
        
        boolean isTrue;
        
        isTrue = EventPaymentController.insertdata(paymentMethod, nameOnCard, creditCardNumber, expMonth, expYear, cvv);
        
        if(isTrue == true) {
            String alertMessage = "Data Insert Successful";
            response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='PaymentGetAllServlet'</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
    }
}