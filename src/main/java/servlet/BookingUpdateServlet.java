package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.CustermizedModel;
import services.CustBookingController;
import services.IBookingService;

@WebServlet("/BookingUpdateServlet")
public class BookingUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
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
	    isTrue = bookingService.updatedata(id, type, date, venue, optinal, notes, attendees, totalCost, startTime, endTime);
	    
	    if(isTrue == true) {
	    	
	    	List<CustermizedModel> custermer_datas = bookingService.getById(id);
	    	 request.setAttribute("custermer_datas",custermer_datas );
	    	
	    	String alertMessage = "Data update succesfully  Successful";
	    	 response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='custemergetall'</script>");
	    	 
	    }
	    
	    else {
	    	RequestDispatcher dis2 =request.getRequestDispatcher("wrong.jsp");
	    	dis2.forward(request,response);
	    }
		
	}
;
}
