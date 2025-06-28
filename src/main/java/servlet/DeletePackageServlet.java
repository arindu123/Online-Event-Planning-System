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

@WebServlet("/DeletePackageServlet")
public class DeletePackageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        EventOperations eventOps = new AddEventController();
        boolean isTrue = eventOps.deleteData(id);
        
        if(isTrue) {
            String alertMessage = "Data Deleted Successful";
            response.getWriter().println("<script>alert('"+alertMessage+"'); window.location.href='ViewPackagesServlet'</script>");
        } else {
            List<AddEventModel> eventDetails = eventOps.getById(id);
            request.setAttribute("eventDetails", eventDetails);
            RequestDispatcher dis = request.getRequestDispatcher("ViewPackages.jsp");
            dis.forward(request, response);
        }
    }
}