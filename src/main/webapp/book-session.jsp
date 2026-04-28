<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.skillswap.models.Learner, com.skillswap.dao.TutorDAO, com.skillswap.models.Tutor" %>
<%
    Learner learner = (Learner) session.getAttribute("learner");
    if (learner == null) {
        response.sendRedirect("login.html");
        return;
    }
    String sessionId = request.getParameter("session_id");
    String tutorId = request.getParameter("tutor_id");
    String tutorName = request.getParameter("tutor_name");
    String subject = request.getParameter("subject");
    String price = request.getParameter("price");
    String mode = request.getParameter("mode");
    String duration = request.getParameter("duration");

    // Get tutor email
    TutorDAO tDAO = new TutorDAO();
    Tutor tObj = tDAO.getTutorById(Integer.parseInt(tutorId));
    String tutorEmail = tObj != null ? tObj.getEmail() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Book Session | SkillSwap+</title>
  <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@400;500&display=swap" rel="stylesheet">
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { font-family: 'DM Sans', sans-serif; background: #f4f9f6; min-height: 100vh; }
    nav { display: flex; align-items: center; justify-content: space-between; padding: 16px 40px; background: white; border-bottom: 1px solid #e8f0eb; }
    .logo { font-family: 'DM Serif Display', serif; font-size: 22px; }
    .logo span { color: #1D9E75; }
    .back { font-size: 14px; color: #555; text-decoration: none; }
    .back:hover { color: #1D9E75; }
    .main { max-width: 700px; margin: 40px auto; padding: 0 24px; }
    .session-banner { background: white; border-radius: 16px; padding: 24px; border: 1px solid #e8f0eb; margin-bottom: 24px; display: flex; align-items: center; gap: 20px; }
    .avatar { width: 56px; height: 56px; border-radius: 50%; background: #E1F5EE; color: #0F6E56; display: flex; align-items: center; justify-content: center; font-size: 18px; font-weight: 500; flex-shrink: 0; }
    .banner-info h2 { font-family: 'DM Serif Display', serif; font-size: 22px; margin-bottom: 4px; }
    .banner-info p { font-size: 13px; color: #888; }
    .banner-meta { display: flex; gap: 12px; margin-top: 10px; flex-wrap: wrap; }
    .meta-chip { font-size: 12px; padding: 4px 12px; border-radius: 20px; background: #f4f9f6; color: #555; border: 1px solid #e8f0eb; }
    .price-chip { background: #E1F5EE; color: #0F6E56; border-color: #c5e8d8; font-weight: 500; }
    .card { background: white; border-radius: 16px; padding: 28px; border: 1px solid #e8f0eb; margin-bottom: 20px; }
    .card h3 { font-size: 16px; font-weight: 500; margin-bottom: 20px; color: #1a1a1a; }
    .field { margin-bottom: 16px; }
    .field label { display: block; font-size: 12px; font-weight: 500; color: #555; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.5px; }
    .field input, .field select, .field textarea { width: 100%; padding: 11px 14px; border: 1.5px solid #e8f0eb; border-radius: 10px; font-size: 14px; font-family: 'DM Sans', sans-serif; background: #fafafa; outline: none; transition: border-color 0.2s; color: #1a1a1a; }
    .field input:focus, .field select:focus, .field textarea:focus { border-color: #1D9E75; background: white; }
    .field textarea { resize: vertical; min-height: 100px; }
    .two-col { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; }
    .btn { width: 100%; padding: 14px; background: #1D9E75; color: white; border: none; border-radius: 12px; font-size: 15px; font-weight: 500; font-family: 'DM Sans', sans-serif; cursor: pointer; transition: background 0.2s; }
    .btn:hover { background: #178a64; }
    .chat-box { border: 1.5px solid #e8f0eb; border-radius: 12px; overflow: hidden; }
    .chat-messages { height: 220px; overflow-y: auto; padding: 16px; background: #fafafa; display: flex; flex-direction: column; gap: 10px; }
    .chat-msg { max-width: 75%; padding: 10px 14px; border-radius: 12px; font-size: 13px; line-height: 1.5; }
    .chat-msg.tutor { background: #f0f0f0; color: #1a1a1a; align-self: flex-start; border-bottom-left-radius: 4px; }
    .chat-msg.learner { background: #1D9E75; color: white; align-self: flex-end; border-bottom-right-radius: 4px; }
    .chat-msg .sender { font-size: 11px; opacity: 0.7; margin-bottom: 3px; font-weight: 500; }
    .chat-input-row { display: flex; gap: 8px; padding: 12px; border-top: 1px solid #e8f0eb; background: white; }
    .chat-input { flex: 1; padding: 9px 14px; border: 1.5px solid #e8f0eb; border-radius: 8px; font-size: 14px; font-family: 'DM Sans', sans-serif; outline: none; }
    .chat-input:focus { border-color: #1D9E75; }
    .btn-send { padding: 9px 18px; background: #1D9E75; color: white; border: none; border-radius: 8px; font-size: 13px; font-weight: 500; font-family: 'DM Sans', sans-serif; cursor: pointer; }
    .note { font-size: 12px; color: #aaa; margin-top: 8px; text-align: center; }
  </style>
</head>
<body>
  <nav>
    <div class="logo">Skill<span>Swap</span>+</div>
    <a href="learner-dashboard.jsp" class="back">← Back to sessions</a>
  </nav>

  <div class="main">
    <div class="session-banner">
      <%
        String initials = tutorName.length() >= 2 ?
          tutorName.substring(0,1).toUpperCase() + tutorName.split(" ")[tutorName.split(" ").length-1].substring(0,1).toUpperCase()
          : tutorName.substring(0,1).toUpperCase();
      %>
      <div class="avatar"><%= initials %></div>
      <div class="banner-info">
        <h2><%= subject %> with <%= tutorName %></h2>
        <p>Fill in your details below to confirm your booking</p>
        <div class="banner-meta">
          <span class="meta-chip price-chip">₹<%= price %>/session</span>
          <span class="meta-chip"><%= duration %> mins</span>
          <span class="meta-chip"><%= mode %></span>
        </div>
      </div>
    </div>

    <div class="card">
      <h3>📋 Booking Details</h3>
      <form action="session" method="post">
        <input type="hidden" name="action" value="book">
        <input type="hidden" name="session_id" value="<%= sessionId %>">
        <input type="hidden" name="tutor_id" value="<%= tutorId %>">
        <input type="hidden" name="tutor_name" value="<%= tutorName %>">
        <input type="hidden" name="tutor_email" value="<%= tutorEmail %>">
        <input type="hidden" name="subject" value="<%= subject %>">

        <div class="field">
          <label>Your Name</label>
          <input type="text" value="<%= learner.getName() %>" readonly style="background:#f0f0f0;">
        </div>
        <div class="field">
          <label>What do you want to learn?</label>
          <textarea name="learning_goals" placeholder="e.g. I want to understand integration by parts and practice 5 exam questions..."></textarea>
        </div>
        <div class="two-col">
          <div class="field">
            <label>Preferred Date</label>
            <input type="date" name="preferred_date" required>
          </div>
          <div class="field">
            <label>Preferred Time</label>
            <input type="time" name="preferred_time" required>
          </div>
        </div>
        <div class="field">
          <label>Session Mode</label>
          <select name="preferred_mode">
            <% if (mode.equals("both")) { %>
              <option value="online">Online</option>
              <option value="offline">Offline / In-person</option>
            <% } else { %>
              <option value="<%= mode %>"><%= mode %></option>
            <% } %>
          </select>
        </div>
        <div class="field">
          <label>Any special requests?</label>
          <textarea name="special_requests" placeholder="e.g. Please focus on past paper questions, bring notes, etc."></textarea>
        </div>
        <button type="submit" class="btn">Confirm Booking 🎓</button>
      </form>
    </div>

    <div class="card">
      <h3>💬 Chat with <%= tutorName %> before booking</h3>
      <div class="chat-box">
        <div class="chat-messages" id="chatMessages">
          <div class="chat-msg tutor">
            <div class="sender"><%= tutorName %></div>
            Hi! I'm <%= tutorName %>. Feel free to ask me anything about the <%= subject %> session before you book!
          </div>
        </div>
        <div class="chat-input-row">
          <input type="text" class="chat-input" id="chatInput" placeholder="Ask something before booking...">
          <button class="btn-send" onclick="sendMessage()">Send</button>
        </div>
      </div>
      <p class="note">💡 This is a pre-booking chat. Full chat unlocks after booking!</p>
    </div>
  </div>

  <script>
    function sendMessage() {
      const input = document.getElementById('chatInput');
      const msg = input.value.trim();
      if (!msg) return;
      const messages = document.getElementById('chatMessages');
      const learnerMsg = document.createElement('div');
      learnerMsg.className = 'chat-msg learner';
      learnerMsg.innerHTML = '<div class="sender">You</div>' + msg;
      messages.appendChild(learnerMsg);
      input.value = '';
      messages.scrollTop = messages.scrollHeight;
      setTimeout(() => {
        const replies = [
          "Great question! I cover that in detail during our session.",
          "Yes absolutely, we can focus on that topic!",
          "I usually start with the basics and then move to exam questions.",
          "Sure! I bring practice sheets and notes for every session.",
          "That's a great area to focus on. Book the session and we'll dive deep!"
        ];
        const reply = replies[Math.floor(Math.random() * replies.length)];
        const tutorMsg = document.createElement('div');
        tutorMsg.className = 'chat-msg tutor';
        tutorMsg.innerHTML = '<div class="sender"><%= tutorName %></div>' + reply;
        messages.appendChild(tutorMsg);
        messages.scrollTop = messages.scrollHeight;
      }, 1000);
    }
    document.getElementById('chatInput').addEventListener('keypress', function(e) {
      if (e.key === 'Enter') sendMessage();
    });
  </script>
</body>
</html>