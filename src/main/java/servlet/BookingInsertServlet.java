package servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import services.CustBookingController;
import services.IBookingService;


@WebServlet("/BookingInsertServlet")
public class BookingInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
				
		HttpSession session = request.getSession(false); // do not create a new session

		if (session == null || session.getAttribute("userId") == null) {
		    // Session is invalid or user not logged in
			response.sendRedirect("login.jsp?loginRequired=true");
			
		    return;
		}
		int userId = (Integer) session.getAttribute("userId");
		
		
		String type = request.getParameter("type");
	    String date = request.getParameter("date");
		String venue = request.getParameter("venue");
	    String optinal = request.getParameter("optinal");
	    String notes = request.getParameter("notes");
	    String attendees = request.getParameter("attendees");
	    String totalCost = request.getParameter("totalCost");
	    String startTime = request.getParameter("startTime");
	    String endTime = request.getParameter("endTime");


	    
	    boolean isTrue;
	    IBookingService bookingService= new CustBookingController();
	    isTrue = bookingService.insertdata(type, date, venue, optinal, notes, attendees, totalCost, startTime, endTime);
	    
	    if(isTrue == true) {
	    	 String alertMessage = "Data Insert Successful";
	    	 response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='custemergetall'</script>");
	    	 
	    }
	    
	    else {
	    	RequestDispatcher dis2 =request.getRequestDispatcher("wrong.jsp");
	    	dis2.forward(request,response);
	    }
	    
	}

}
