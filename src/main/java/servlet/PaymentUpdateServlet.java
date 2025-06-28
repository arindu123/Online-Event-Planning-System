package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.EventModel;
import services.EventPaymentController;

@WebServlet("/PaymentUpdateServlet")
public class PaymentUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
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
        
        int convertedId = Integer.parseInt(id);
        isTrue = EventPaymentController.updatedata(convertedId, paymentMethod, nameOnCard, creditCardNumber, expMonth, expYear, cvv);
        
        if(isTrue == true) {
            List<EventModel> paymentdetails = EventPaymentController.getById(id);
            request.setAttribute("paymentdetails", paymentdetails);
            
            String alertMessage = "Data Update Successful";
            response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='PaymentGetAllServlet'</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
    }
}