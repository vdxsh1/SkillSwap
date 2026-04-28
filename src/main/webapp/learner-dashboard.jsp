<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.skillswap.models.Learner, com.skillswap.dao.SessionDAO, com.skillswap.dao.ReviewDAO, java.util.List, java.util.Map" %>
<%
    Learner learner = (Learner) session.getAttribute("learner");
    if (learner == null) {
        response.sendRedirect("login.html");
        return;
    }
    SessionDAO sessionDAO = new SessionDAO();
    List<Map<String, Object>> sessions = sessionDAO.getAvailableSessions();
    List<Map<String, Object>> bookedSessions = sessionDAO.getSessionsByLearner(learner.getLearnerId());
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>SkillSwap+ | Find Sessions</title>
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
    .hero { background: white; padding: 32px 40px; border-bottom: 1px solid #e8f0eb; }
    .hero h1 { font-family: 'DM Serif Display', serif; font-size: 30px; margin-bottom: 6px; }
    .hero h1 em { color: #1D9E75; font-style: italic; }
    .hero p { font-size: 14px; color: #888; margin-bottom: 20px; }
    .search-bar { display: flex; gap: 10px; flex-wrap: wrap; }
    .search-bar input { padding: 10px 14px; border: 1.5px solid #e8f0eb; border-radius: 10px; font-size: 14px; font-family: 'DM Sans', sans-serif; background: #fafafa; outline: none; flex: 1; min-width: 160px; }
    .search-bar input:focus { border-color: #1D9E75; }
    .btn-search { padding: 10px 24px; background: #1D9E75; color: white; border: none; border-radius: 10px; font-size: 14px; font-weight: 500; font-family: 'DM Sans', sans-serif; cursor: pointer; }
    .btn-search:hover { background: #178a64; }
    .content { padding: 28px 40px; }
    .section-title { font-size: 13px; font-weight: 500; text-transform: uppercase; letter-spacing: 0.5px; color: #888; margin-bottom: 20px; }
    .session-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 16px; }
    .session-card { background: white; border-radius: 16px; padding: 22px; border: 1px solid #e8f0eb; transition: border-color 0.2s, transform 0.2s; }
    .session-card:hover { border-color: #1D9E75; transform: translateY(-2px); }
    .sc-head { display: flex; align-items: center; gap: 12px; margin-bottom: 14px; }
    .avatar { width: 44px; height: 44px; border-radius: 50%; background: #E1F5EE; color: #0F6E56; display: flex; align-items: center; justify-content: center; font-size: 14px; font-weight: 500; flex-shrink: 0; }
    .tutor-name { font-weight: 500; font-size: 15px; margin-bottom: 2px; }
    .tutor-loc { font-size: 12px; color: #888; }
    .subject { font-family: 'DM Serif Display', serif; font-size: 18px; margin-bottom: 6px; }
    .description { font-size: 13px; color: #888; margin-bottom: 14px; line-height: 1.5; }
    .tags { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 14px; }
    .tag { font-size: 11px; padding: 3px 10px; border-radius: 20px; background: #f4f9f6; color: #555; border: 1px solid #e8f0eb; }
    .sc-footer { display: flex; align-items: center; justify-content: space-between; margin-bottom: 14px; }
    .price { font-size: 18px; font-weight: 500; color: #1D9E75; }
    .price span { font-size: 12px; color: #888; font-weight: 400; }
    .stars { font-size: 12px; color: #BA7517; }
    .mode-badge { font-size: 11px; padding: 3px 9px; border-radius: 20px; }
    .online { background: #E1F5EE; color: #0F6E56; }
    .offline { background: #FAEEDA; color: #854F0B; }
    .both { background: #E6F1FB; color: #185FA5; }
    .btn-book { width: 100%; padding: 10px; background: #1D9E75; color: white; border: none; border-radius: 10px; font-size: 14px; font-weight: 500; font-family: 'DM Sans', sans-serif; cursor: pointer; transition: background 0.2s; display: block; text-align: center; text-decoration: none; }
    .btn-book:hover { background: #178a64; }
    .reviews-section { margin-top: 14px; border-top: 1px solid #f0f0f0; padding-top: 14px; }
    .review-title { font-size: 12px; font-weight: 500; color: #888; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 10px; }
    .review-item { margin-bottom: 8px; }
    .review-header { display: flex; justify-content: space-between; margin-bottom: 3px; }
    .reviewer { font-size: 12px; font-weight: 500; }
    .review-text { font-size: 12px; color: #888; line-height: 1.4; }
    .success-msg { background: #E1F5EE; color: #0F6E56; padding: 12px 16px; border-radius: 10px; font-size: 14px; margin-bottom: 20px; }
    .empty-state { text-align: center; padding: 60px 20px; color: #aaa; }
    .duration-badge { font-size: 11px; color: #888; margin-bottom: 14px; }
    .booked-section { padding: 0 40px 40px; }
    .booked-item { background: white; border-radius: 14px; padding: 18px 22px; border: 1px solid #e8f0eb; display: flex; align-items: center; justify-content: space-between; margin-bottom: 10px; }
    .booked-item p { font-weight: 500; font-size: 15px; margin-bottom: 4px; }
    .booked-item span { font-size: 12px; color: #888; }
    .status-pending { font-size: 12px; padding: 4px 12px; border-radius: 20px; background: #FAEEDA; color: #854F0B; font-weight: 500; }
    .status-confirmed { font-size: 12px; padding: 4px 12px; border-radius: 20px; background: #E1F5EE; color: #0F6E56; font-weight: 500; }
    .status-completed { font-size: 12px; padding: 4px 12px; border-radius: 20px; background: #f0f0f0; color: #888; font-weight: 500; }
  </style>
</head>
<body>
  <nav>
    <div class="logo">Skill<span>Swap</span>+</div>
    <div class="nav-right">
      <span class="welcome">Hey, <strong><%= learner.getName() %></strong></span>
      <a href="logout" class="btn-logout">Logout</a>
    </div>
  </nav>

  <div class="hero">
    <h1>Find your <em>perfect session</em></h1>
    <p>Book one-on-one sessions with student tutors near you or online</p>
    <div class="search-bar">
      <input type="text" id="searchInput" placeholder="Search by subject, tutor name..." oninput="filterSessions()">
      <input type="text" id="cityInput" placeholder="City..." oninput="filterSessions()" style="flex: 0.4;">
      <button class="btn-search" onclick="filterSessions()">Search</button>
    </div>
  </div>

  <div class="content">
    <% if (request.getParameter("booked") != null) { %>
    <div class="success-msg">🎉 Session booked! Check your email for confirmation.</div>
    <% } %>

    <% if (!bookedSessions.isEmpty()) { %>
    <div class="section-title">Your booked sessions (<%= bookedSessions.size() %>)</div>
    <div style="margin-bottom: 32px;">
      <% for (Map<String, Object> b : bookedSessions) {
          String bStatus = (String) b.get("status");
          String statusClass = bStatus.equals("confirmed") ? "status-confirmed" : bStatus.equals("completed") ? "status-completed" : "status-pending";
      %>
      <div class="booked-item">
        <div>
          <p><%= b.get("subject") %> with <%= b.get("tutor_name") %></p>
          <span><%= b.get("scheduled_at") %> · <%= b.get("mode") %> · ⏱ <%= b.get("duration") %> mins · ₹<%= b.get("price") %></span>
        </div>
        <span class="<%= statusClass %>"><%= bStatus %></span>
      </div>
      <% } %>
    </div>
    <% } %>

    <div class="section-title">Available sessions (<%= sessions.size() %>)</div>
    <div class="session-grid" id="sessionGrid">
      <% if (sessions.isEmpty()) { %>
        <div class="empty-state">
          <div style="font-size:40px;">📚</div>
          <p>No sessions available yet. Check back soon!</p>
        </div>
      <% } else { for (Map<String, Object> s : sessions) {
          String tutorName = (String) s.get("tutor_name");
          String initials = tutorName.length() >= 2 ?
            tutorName.substring(0,1).toUpperCase() + tutorName.split(" ")[tutorName.split(" ").length-1].substring(0,1).toUpperCase()
            : tutorName.substring(0,1).toUpperCase();
          String mode = (String) s.get("mode");
          String modeClass = mode.equals("online") ? "online" : mode.equals("offline") ? "offline" : "both";
          double rating = (double) s.get("avg_rating");
          String skills = (String) s.get("skills");
          ReviewDAO reviewDAO = new ReviewDAO();
          List<Map<String, Object>> reviews = reviewDAO.getReviewsForTutorAsMap((int) s.get("tutor_id"));
      %>
      <div class="session-card" data-subject="<%= s.get("subject") %>" data-tutor="<%= tutorName %>" data-city="<%= s.get("city") %>">
        <div class="sc-head">
          <div class="avatar"><%= initials %></div>
          <div>
            <div class="tutor-name"><%= tutorName %></div>
            <div class="tutor-loc">📍 <%= s.get("city") %></div>
          </div>
        </div>
        <div class="subject"><%= s.get("subject") %></div>
        <div class="description"><%= s.get("description") != null ? s.get("description") : "" %></div>
        <div class="tags">
          <% if (skills != null) { for (String skill : skills.split(",")) { %>
            <span class="tag"><%= skill.trim() %></span>
          <% } } %>
        </div>
        <div class="sc-footer">
          <div class="price">₹<%= s.get("price") %> <span>/ session</span></div>
          <span class="mode-badge <%= modeClass %>"><%= mode %></span>
          <span class="stars">★ <%= rating == 0 ? "New" : rating %></span>
        </div>
        <div class="duration-badge">⏱ <%= s.get("duration") %> minutes</div>
        <a href="book-session.jsp?session_id=<%= s.get("session_id") %>&tutor_id=<%= s.get("tutor_id") %>&tutor_name=<%= tutorName %>&subject=<%= s.get("subject") %>&price=<%= s.get("price") %>&mode=<%= s.get("mode") %>&duration=<%= s.get("duration") %>" class="btn-book">
          Book this session
        </a>
        <% if (!reviews.isEmpty()) { %>
        <div class="reviews-section">
          <div class="review-title">What students say</div>
          <% for (Map<String, Object> r : reviews) { %>
          <div class="review-item">
            <div class="review-header">
              <span class="reviewer"><%= r.get("reviewer_name") %></span>
              <span class="stars"><% int rating2 = (int) r.get("rating"); for (int i = 0; i < rating2; i++) { out.print("★"); } %></span>
            </div>
            <div class="review-text"><%= r.get("comment") %></div>
          </div>
          <% } %>
        </div>
        <% } %>
      </div>
      <% } } %>
    </div>
  </div>

  <script>
    function filterSessions() {
      const search = document.getElementById('searchInput').value.toLowerCase();
      const city = document.getElementById('cityInput').value.toLowerCase();
      document.querySelectorAll('.session-card').forEach(card => {
        const subject = card.dataset.subject.toLowerCase();
        const tutor = card.dataset.tutor.toLowerCase();
        const cardCity = card.dataset.city.toLowerCase();
        const matches = (subject.includes(search) || tutor.includes(search)) && cardCity.includes(city);
        card.style.display = matches ? 'block' : 'none';
      });
    }
  </script>
</body>
</html>