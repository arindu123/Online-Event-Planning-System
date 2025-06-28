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


@WebServlet("/DeleteServlet")
public class PaymentDeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		boolean isTrue;
		isTrue = EventPaymentController.deletedata(id);
		
		if(isTrue == true) {
			
			String alertMessage = "Data Delete Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='PaymentGetAllServlet'</script>");
		}
		else {
			
			List<EventModel> paymentdetails= EventPaymentController.getById(id);
			request.setAttribute("paymentdetails",paymentdetails);
			
			RequestDispatcher dispacher = request.getRequestDispatcher("wrong.jsp");
			dispacher.forward(request, response);
		}
	}

}
