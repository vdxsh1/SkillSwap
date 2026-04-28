package com.skillswap.servlets;

import com.skillswap.dao.LearnerDAO;
import com.skillswap.dao.TutorDAO;
import com.skillswap.models.Learner;
import com.skillswap.models.Tutor;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String role = request.getParameter("role");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            if (role.equals("tutor")) {
                TutorDAO dao = new TutorDAO();
                Tutor t = dao.loginTutor(email, password);
                if (t != null) {
                    HttpSession session = request.getSession();
                    session.setAttribute("tutor", t);
                    session.setAttribute("role", "tutor");
                    response.sendRedirect("tutor-dashboard.jsp");
                } else {
                    response.sendRedirect("login.html?error=true");
                }
            } else {
                LearnerDAO dao = new LearnerDAO();
                Learner l = dao.loginLearner(email, password);
                if (l != null) {
                    HttpSession session = request.getSession();
                    session.setAttribute("learner", l);
                    session.setAttribute("role", "learner");
                    TutorDAO tutorDAO = new TutorDAO();
                    List<Tutor> allTutors = tutorDAO.getAllTutors();
                    session.setAttribute("tutors", allTutors);
                    request.getRequestDispatcher("learner-dashboard.jsp").forward(request, response);
                } else {
                    response.sendRedirect("login.html?error=true");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.html?error=true");
        }
    }
}