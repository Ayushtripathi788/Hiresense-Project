package hiresenseapp.controllers;

import java.io.IOException;
import java.util.List;

import hiresenseapp.dao.JobDao;
import hiresenseapp.pojo.JobPojo;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


public class EmployerDashboardServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 HttpSession session = request.getSession(false);
         if(session == null || session.getAttribute("userId")==null||!"employer".equals((String)session.getAttribute("userRole"))) {
       	  response.sendRedirect("Login.jsp");
       	  return;
         }
         int employerId=(Integer)session.getAttribute("userId");
         String search = request.getParameter("search");
         String sort = request.getParameter("sort");
         String status = request.getParameter("status");
         try {
        	 List<JobPojo>JobList=JobDao.getJobsByEmployer(employerId, search, status, sort);
        	 request.setAttribute("jobList",JobList);
        	 request.setAttribute("search",search);
        	 request.setAttribute("sort",sort);
        	 request.setAttribute("status",status);
        	 RequestDispatcher rd=request.getRequestDispatcher("employeDashboard.jsp");
         }catch(Exception ex) {
        	 ex.printStackTrace();
        	 response.sendRedirect("error.jsp");
         }
	} 

}
