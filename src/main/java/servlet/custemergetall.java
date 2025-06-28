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


@WebServlet("/custemergetall")
public class custemergetall extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
    	IBookingService bookingService= new CustBookingController();
        List<CustermizedModel> custermer_datas = bookingService.getAlldata();
    	
    	request.setAttribute("custermer_datas", custermer_datas);
    	
    	RequestDispatcher dispatcher = request.getRequestDispatcher("cdisplay.jsp");
    	dispatcher.forward(request, response);
    	
    }
    
protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
    	doGet(request, response);
	}
    	
    	
}
