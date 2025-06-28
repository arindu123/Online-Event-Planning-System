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

import model.Rate;
import services.RateDao;

/**
 * Servlet implementation class ReqUpdateServlet
 */
@WebServlet("/ReqUpdateServlet")
public class ReqUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ReqUpdateServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession(false); // do not create a new session

		if (session == null || session.getAttribute("userId") == null) {
		    // Session is invalid or user not logged in
			response.sendRedirect("login.jsp?loginRequired=true");

		    
		    
		    return;
		}

		int userId = (Integer) session.getAttribute("userId");
		
		List<Rate> myRaList = RateDao.getRateById(userId);
		
		
		
		
		
		
		if (myRaList == null || myRaList.isEmpty()) {
		    //  if no ratings are found
			
		    response.sendRedirect("addRating.jsp");
		    
		} else {
		    //  if ratings exist
			request.setAttribute("myRaList", myRaList);
			RequestDispatcher dispatcher = request.getRequestDispatcher("updateRate.jsp");
	        dispatcher.forward(request, response);
		   
		}
		
		

		
		
	
		
		
		
		
		
		
		
	}

}
