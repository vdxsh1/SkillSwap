package com.skillswap.servlets;

import com.skillswap.dao.TutorDAO;
import com.skillswap.models.Tutor;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String skill = request.getParameter("skill");
        String city = request.getParameter("city");
        String mode = request.getParameter("mode");

        if (skill == null) skill = "";
        if (city == null) city = "";
        if (mode == null) mode = "online";

        try {
            TutorDAO dao = new TutorDAO();
            List<Tutor> tutors = dao.searchTutors(skill, city, mode);
            request.setAttribute("tutors", tutors);
            request.getRequestDispatcher("learner-dashboard.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("learner-dashboard.jsp");
        }
    }
}