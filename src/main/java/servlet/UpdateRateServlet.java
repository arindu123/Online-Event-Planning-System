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
 * Servlet implementation class UpdateRateServlet
 */
@WebServlet("/UpdateRateServlet")
public class UpdateRateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateRateServlet() {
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
		
		HttpSession session = request.getSession(false); // Use false to avoid creating a new session

		if (session == null || session.getAttribute("userId") == null) {
		    // User not logged in or session expired
		    response.sendRedirect("login.jsp"); // redirect to login	
		    return; // stop the method hear
		}

		int userId = (Integer) session.getAttribute("userId");
		
		
		
		String action=request.getParameter("action");
		String rId=request.getParameter("rId");
		String rValue=request.getParameter("rating");
		String rText=request.getParameter("feedback");
		String rDevice=request.getParameter("device");
		
		
		if(action.equals("update")) {
			
			boolean isTrue=false;
			isTrue=RateDao.upDateRate(userId, rId, rValue, rText, rDevice);
			
			if (isTrue) {
			    List<Rate> myRaList = RateDao.getRateById(userId); 
			    request.setAttribute("myRaList", myRaList);
			    request.setAttribute("successMessage", "Rating updated successfully!");
			    RequestDispatcher dispatcher = request.getRequestDispatcher("updateRate.jsp");
			    dispatcher.forward(request, response);
			}

			else {

				request.setAttribute("successMessage", "Rating update fail !");
				RequestDispatcher dispatcher = request.getRequestDispatcher("error.jsp");
		        dispatcher.forward(request, response);
				
				
			}
			
			
		}
		
		else if(action.equals("delete")) {
		    boolean isTrue = RateDao.deleteRate(rId);
		    System.out.println(isTrue);

		    if(isTrue) {
		    	List<Rate> myRaList = RateDao.getRateById(userId); // fetch updated list
		        request.setAttribute("myRaList", myRaList);
		        
		        session = request.getSession(false); // ✅ won't create a new session
		        if (session != null) {
		            session.setAttribute("message", "Rating deleted successfully!");
		        }

		        
		        response.sendRedirect("ListRatingServlet");

		    } else {
		    	request.setAttribute("successMessage", "Rating Delete Fail!");
		        RequestDispatcher dispatcher = request.getRequestDispatcher("error.jsp");
		        dispatcher.forward(request, response);
		    }
		}

		
		
		
	}

}
