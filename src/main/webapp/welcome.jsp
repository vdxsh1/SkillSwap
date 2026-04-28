<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.skillswap.models.Tutor, com.skillswap.models.Learner" %>
<%
    String role = (String) session.getAttribute("role");
    String name = "";
    if (role == null) {
        response.sendRedirect("login.html");
        return;
    }
    if (role.equals("tutor")) {
        Tutor t = (Tutor) session.getAttribute("tutor");
        name = t.getName();
    } else {
        Learner l = (Learner) session.getAttribute("learner");
        name = l.getName();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Welcome to SkillSwap+</title>
  <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      font-family: 'DM Sans', sans-serif;
      background: #f4f9f6;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .card {
      background: white;
      border-radius: 24px;
      padding: 60px 48px;
      text-align: center;
      max-width: 480px;
      width: 100%;
      box-shadow: 0 4px 32px rgba(0,0,0,0.08);
      animation: fadeUp 0.5s ease;
    }

    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .emoji { font-size: 56px; margin-bottom: 20px; }

    h1 {
      font-family: 'DM Serif Display', serif;
      font-size: 32px;
      color: #1a1a1a;
      margin-bottom: 12px;
    }

    h1 em { color: #1D9E75; font-style: italic; }

    p {
      font-size: 15px;
      color: #888;
      line-height: 1.7;
      margin-bottom: 32px;
    }

    .btn {
      display: inline-block;
      padding: 14px 36px;
      background: #1D9E75;
      color: white;
      border-radius: 12px;
      font-size: 15px;
      font-weight: 500;
      text-decoration: none;
      transition: background 0.2s;
    }

    .btn:hover { background: #178a64; }

    .role-badge {
      display: inline-block;
      padding: 4px 14px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 500;
      margin-bottom: 20px;
      background: #E1F5EE;
      color: #0F6E56;
    }
  </style>
</head>
<body>
  <div class="card">
    <div class="emoji">🎓</div>
    <div class="role-badge"><%= role.toUpperCase() %></div>
    <h1>Welcome to<br><em>SkillSwap+</em>, <%= name.split(" ")[0] %>!</h1>
    <p>
      <% if (role.equals("tutor")) { %>
        Your tutor profile is live! Learners can now find you and book sessions with you.
      <% } else { %>
        You're all set! Start exploring tutors near you or online and book your first session.
      <% } %>
    </p>
    <a href="<%= role.equals("tutor") ? "tutor-dashboard.jsp" : "learner-dashboard.jsp" %>" class="btn">
      Go to my dashboard →
    </a>
  </div>

  <script>
    // Auto redirect after 4 seconds
    setTimeout(() => {
      window.location.href = "<%= role.equals("tutor") ? "tutor-dashboard.jsp" : "learner-dashboard.jsp" %>";
    }, 4000);
  </script>
</body>
</html>