package com.skillswap.servlets;

import com.skillswap.dao.SessionDAO;
import com.skillswap.models.Tutor;
import com.skillswap.models.Learner;
import com.skillswap.utils.EmailUtil;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/session")
public class SessionServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            SessionDAO dao = new SessionDAO();

            if (action.equals("create")) {
                Tutor tutor = (Tutor) request.getSession().getAttribute("tutor");
                if (tutor == null) {
                    response.sendRedirect("login.html");
                    return;
                }
                String subject = request.getParameter("subject");
                String description = request.getParameter("description");
                String mode = request.getParameter("mode");
                double price = Double.parseDouble(request.getParameter("price"));
                String scheduledAt = request.getParameter("scheduledAt");
                int duration = Integer.parseInt(request.getParameter("duration"));

                dao.createSession(tutor.getTutorId(), subject, description, mode, price, scheduledAt, duration);
                response.sendRedirect("tutor-dashboard.jsp?success=true");

            } else if (action.equals("book")) {
                Learner learner = (Learner) request.getSession().getAttribute("learner");
                if (learner == null) {
                    response.sendRedirect("login.html");
                    return;
                }
                int sessionId = Integer.parseInt(request.getParameter("session_id"));
                String tutorEmail = request.getParameter("tutor_email");
                String tutorName = request.getParameter("tutor_name");
                String subject = request.getParameter("subject");

                boolean booked = dao.bookSession(sessionId, learner.getLearnerId());
                if (booked) {
                    if (tutorEmail != null && !tutorEmail.isEmpty()) {
                        EmailUtil.sendBookingNotificationToTutor(tutorEmail, tutorName, learner.getName(), subject);
                    }
                    EmailUtil.sendBookingEmail(learner.getEmail(), learner.getName(), tutorName, subject);
                }
                response.sendRedirect("learner-dashboard.jsp?booked=true");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("learner-dashboard.jsp?error=true");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            SessionDAO dao = new SessionDAO();
            List<Map<String, Object>> sessions = dao.getAvailableSessions();
            request.getSession().setAttribute("sessions", sessions);
            response.sendRedirect("learner-dashboard.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("learner-dashboard.jsp");
        }
    }
}