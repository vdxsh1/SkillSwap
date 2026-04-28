package com.skillswap.servlets;

import com.skillswap.dao.LearnerDAO;
import com.skillswap.dao.TutorDAO;
import com.skillswap.models.Learner;
import com.skillswap.models.Tutor;
import com.skillswap.utils.EmailUtil;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;


@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String role = request.getParameter("role");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String city = request.getParameter("city");

        try {
            if (role.equals("tutor")) {
                String bio = request.getParameter("bio");
                String skills = request.getParameter("skills");
                double hourlyRate = Double.parseDouble(request.getParameter("hourlyRate"));
                String mode = request.getParameter("mode");

                Tutor t = new Tutor();
                t.setName(name);
                t.setEmail(email);
                t.setPassword(password);
                t.setCity(city);
                t.setBio(bio);
                t.setSkills(skills);
                t.setHourlyRate(hourlyRate);
                t.setMode(mode);

                TutorDAO dao = new TutorDAO();
                dao.registerTutor(t);
                EmailUtil.sendWelcomeEmail(email, name, "tutor");
                HttpSession session = request.getSession();
                session.setAttribute("tutor", t);
                session.setAttribute("role", "tutor");
                response.sendRedirect("welcome.jsp");

            } else {
                Learner l = new Learner();
                l.setName(name);
                l.setEmail(email);
                l.setPassword(password);
                l.setCity(city);

                LearnerDAO dao = new LearnerDAO();
                dao.registerLearner(l);
                EmailUtil.sendWelcomeEmail(email, name, "learner");
                HttpSession session = request.getSession();
                session.setAttribute("learner", l);
                session.setAttribute("role", "learner");
                TutorDAO tutorDAO = new TutorDAO();
                List<Tutor> allTutors = tutorDAO.getAllTutors();
                session.setAttribute("tutors", allTutors);
                response.sendRedirect("welcome.jsp");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.html?error=true");
        }
    }
}