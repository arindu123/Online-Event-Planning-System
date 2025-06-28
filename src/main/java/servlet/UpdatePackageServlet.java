package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.AddEventModel;
import services.AddEventController;
import services.EventOperations;

@WebServlet("/UpdatePackageServlet")
public class UpdatePackageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        String eventType = request.getParameter("eventType");
        String packageName = request.getParameter("packageName");
        String month = request.getParameter("month");
        String seats = request.getParameter("seats");
        String price = request.getParameter("price");
        String venue = request.getParameter("venue");
        
        EventOperations eventOps = new AddEventController();
        boolean isTrue = eventOps.updateData(id, eventType, packageName, month, seats, price, venue);
        
        if(isTrue) {
            List<AddEventModel> eventDetails = eventOps.getById(id);
            request.setAttribute("eventDetails", eventDetails);
            String alertMessage = "Data Updated Successfully";
            response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='ViewPackagesServlet'</script>");
        } else {
            request.setAttribute("errorMessage", "Cannot add event package. Make sure the selected month is not in the past.");
            RequestDispatcher dis = request.getRequestDispatcher("UpdatePackages.jsp");
            dis.forward(request, response);        
        }
    }
}