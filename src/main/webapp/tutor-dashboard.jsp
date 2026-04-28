<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.skillswap.models.Tutor, com.skillswap.dao.SessionDAO, java.util.List, java.util.Map" %>
<%
    Tutor tutor = (Tutor) session.getAttribute("tutor");
    if (tutor == null) {
        response.sendRedirect("login.html");
        return;
    }
    SessionDAO sessionDAO = new SessionDAO();
    List<Map<String, Object>> mySessions = sessionDAO.getSessionsByTutor(tutor.getTutorId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SkillSwap+ | Tutor Dashboard</title>
  <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'DM Sans', sans-serif; background: #f4f9f6; min-height: 100vh; }
    nav { display: flex; align-items: center; justify-content: space-between; padding: 16px 40px; background: white; border-bottom: 1px solid #e8f0eb; }
    .logo { font-family: 'DM Serif Display', serif; font-size: 22px; }
    .logo span { color: #1D9E75; }
    .nav-right { display: flex; align-items: center; gap: 20px; }
    .welcome { font-size: 14px; color: #555; }
    .welcome strong { color: #1a1a1a; }
    .btn-logout { font-size: 13px; color: #e53e3e; text-decoration: none; padding: 7px 14px; border: 1px solid #fcc; border-radius: 8px; }
    .content { padding: 32px 40px; max-width: 900px; }
    .page-title { font-family: 'DM Serif Display', serif; font-size: 30px; margin-bottom: 6px; }
    .page-sub { font-size: 14px; color: #888; margin-bottom: 28px; }
    .stats-row { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 32px; }
    .stat-card { background: white; border-radius: 16px; padding: 20px 24px; border: 1px solid #e8f0eb; }
    .stat-label { font-size: 12px; color: #888; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 8px; }
    .stat-val { font-family: 'DM Serif Display', serif; font-size: 28px; }
    .card { background: white; border-radius: 16px; padding: 28px; border: 1px solid #e8f0eb; margin-bottom: 24px; }
    .card h3 { font-size: 16px; font-weight: 500; margin-bottom: 20px; color: #1a1a1a; }
    .field { margin-bottom: 14px; }
    .field label { display: block; font-size: 12px; font-weight: 500; color: #555; margin-bottom: 5px; text-transform: uppercase; letter-spacing: 0.5px; }
    .field input, .field select, .field textarea { width: 100%; padding: 10px 14px; border: 1.5px solid #e8f0eb; border-radius: 10px; font-size: 14px; font-family: 'DM Sans', sans-serif; background: #fafafa; outline: none; transition: border-color 0.2s; }
    .field input:focus, .field select:focus, .field textarea:focus { border-color: #1D9E75; background: white; }
    .two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
    .btn { padding: 11px 24px; background: #1D9E75; color: white; border: none; border-radius: 10px; font-size: 14px; font-weight: 500; font-family: 'DM Sans', sans-serif; cursor: pointer; transition: background 0.2s; }
    .btn:hover { background: #178a64; }
    .session-item { padding: 16px; border: 1px solid #e8f0eb; border-radius: 12px; margin-bottom: 10px; display: flex; align-items: center; justify-content: space-between; }
    .session-info p { font-size: 14px; font-weight: 500; margin-bottom: 3px; }
    .session-info span { font-size: 12px; color: #888; }
    .status-pill { font-size: 11px; padding: 4px 12px; border-radius: 20px; font-weight: 500; }
    .available { background: #E1F5EE; color: #0F6E56; }
    .pending { background: #FAEEDA; color: #854F0B; }
    .confirmed { background: #E6F1FB; color: #185FA5; }
    .completed { background: #f0f0f0; color: #888; }
    .success-msg { background: #E1F5EE; color: #0F6E56; padding: 12px 16px; border-radius: 10px; font-size: 14px; margin-bottom: 20px; }
  </style>
</head>
<body>
  <nav>
    <div class="logo">Skill<span>Swap</span>+</div>
    <div class="nav-right">
      <span class="welcome">Hey, <strong><%= tutor.getName() %></strong></span>
      <a href="logout" class="btn-logout">Logout</a>
    </div>
  </nav>

  <div class="content">
    <div class="page-title">Tutor Dashboard</div>
    <div class="page-sub">Create sessions and track your bookings</div>

    <% if (request.getParameter("success") != null) { %>
    <div class="success-msg">✅ Session created successfully! Learners can now book it.</div>
    <% } %>

    <div class="stats-row">
      <div class="stat-card">
        <div class="stat-label">Total Sessions</div>
        <div class="stat-val"><%= mySessions.size() %></div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Avg Rating</div>
        <div class="stat-val"><%= tutor.getAvgRating() == 0 ? "New" : tutor.getAvgRating() %></div>
      </div>
      <div class="stat-card">
        <div class="stat-label">Hourly Rate</div>
        <div class="stat-val">₹<%= (int)tutor.getHourlyRate() %></div>
      </div>
    </div>

    <!-- Create Session Form -->
    <div class="card">
      <h3>➕ Create a New Session</h3>
      <form action="session" method="post">
        <input type="hidden" name="action" value="create">
        <div class="field">
          <label>Subject</label>
          <input type="text" name="subject" placeholder="e.g. Calculus, Python Basics..." required>
        </div>
        <div class="field">
          <label>Description</label>
          <textarea name="description" rows="3" placeholder="What will you cover in this session?"></textarea>
        </div>
        <div class="two-col">
          <div class="field">
            <label>Price (₹)</label>
            <input type="number" name="price" placeholder="250" required>
          </div>
          <div class="field">
            <label>Duration (minutes)</label>
            <input type="number" name="duration" placeholder="60" value="60" required>
          </div>
        </div>
        <div class="two-col">
          <div class="field">
            <label>Mode</label>
            <select name="mode">
              <option value="online">Online</option>
              <option value="offline">Offline</option>
              <option value="both">Both</option>
            </select>
          </div>
          <div class="field">
            <label>Date &amp; Time</label>
            <input type="datetime-local" name="scheduledAt" required>
          </div>
        </div>
        <button type="submit" class="btn">Create Session</button>
      </form>
    </div>

    <!-- My Sessions -->
    <div class="card">
      <h3>📅 My Sessions</h3>
      <% if (mySessions.isEmpty()) { %>
        <p style="color:#888; font-size:14px;">No sessions yet. Create your first one above!</p>
      <% } else { for (Map<String, Object> s : mySessions) { %>
        <div class="session-item">
          <div class="session-info">
            <p><%= s.get("subject") %> · ₹<%= s.get("price") %> · <%= s.get("duration") %> mins</p>
            <span>
              <%= s.get("scheduled_at") %> · <%= s.get("mode") %>
              <% if (s.get("learner_name") != null) { %> · Booked by: <strong><%= s.get("learner_name") %></strong><% } %>
            </span>
          </div>
          <span class="status-pill <%= s.get("status") %>"><%= s.get("status") %></span>
        </div>
      <% } } %>
    </div>
  </div>
</body>
</html>