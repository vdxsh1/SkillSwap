package com.skillswap.dao;

import com.skillswap.utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class SessionDAO {

    public boolean createSession(int tutorId, String subject, String description,
                                  String mode, double price, String scheduledAt, int duration) throws SQLException {
        String sql = "INSERT INTO sessions (tutor_id, subject, description, mode, price, scheduled_at, duration, status) VALUES (?, ?, ?, ?, ?, ?, ?, 'available')";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ps.setString(2, subject);
            ps.setString(3, description);
            ps.setString(4, mode);
            ps.setDouble(5, price);
            ps.setString(6, scheduledAt);
            ps.setInt(7, duration);
            return ps.executeUpdate() > 0;
        }
    }

    public boolean bookSession(int sessionId, int learnerId) throws SQLException {
        String sql = "UPDATE sessions SET learner_id = ?, status = 'pending' WHERE session_id = ? AND status = 'available'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, learnerId);
            ps.setInt(2, sessionId);
            return ps.executeUpdate() > 0;
        }
    }

    public List<Map<String, Object>> getAvailableSessions() throws SQLException {
        String sql = "SELECT s.*, t.name as tutor_name, t.city, t.avg_rating, t.skills " +
                     "FROM sessions s JOIN tutors t ON s.tutor_id = t.tutor_id " +
                     "WHERE s.status = 'available' ORDER BY t.avg_rating DESC LIMIT 50";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> session = new HashMap<>();
                session.put("session_id", rs.getInt("session_id"));
                session.put("tutor_id", rs.getInt("tutor_id"));
                session.put("tutor_name", rs.getString("tutor_name"));
                session.put("city", rs.getString("city"));
                session.put("avg_rating", rs.getDouble("avg_rating"));
                session.put("subject", rs.getString("subject"));
                session.put("description", rs.getString("description"));
                session.put("mode", rs.getString("mode"));
                session.put("price", rs.getDouble("price"));
                session.put("scheduled_at", rs.getString("scheduled_at"));
                session.put("duration", rs.getInt("duration"));
                session.put("skills", rs.getString("skills"));
                list.add(session);
            }
        }
        return list;
    }

    public List<Map<String, Object>> getSessionsByTutor(int tutorId) throws SQLException {
        String sql = "SELECT s.*, l.name as learner_name FROM sessions s " +
                     "LEFT JOIN learners l ON s.learner_id = l.learner_id " +
                     "WHERE s.tutor_id = ? ORDER BY s.created_at DESC";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> session = new HashMap<>();
                session.put("session_id", rs.getInt("session_id"));
                session.put("subject", rs.getString("subject"));
                session.put("mode", rs.getString("mode"));
                session.put("price", rs.getDouble("price"));
                session.put("scheduled_at", rs.getString("scheduled_at"));
                session.put("status", rs.getString("status"));
                session.put("learner_name", rs.getString("learner_name"));
                session.put("duration", rs.getInt("duration"));
                list.add(session);
            }
        }
        return list;
    }
    public List<Map<String, Object>> getSessionsByLearner(int learnerId) throws SQLException {
        String sql = "SELECT s.*, t.name as tutor_name, t.city, t.avg_rating " +
                     "FROM sessions s JOIN tutors t ON s.tutor_id = t.tutor_id " +
                     "WHERE s.learner_id = ? ORDER BY s.scheduled_at DESC";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, learnerId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> session = new HashMap<>();
                session.put("session_id", rs.getInt("session_id"));
                session.put("subject", rs.getString("subject"));
                session.put("tutor_name", rs.getString("tutor_name"));
                session.put("mode", rs.getString("mode"));
                session.put("price", rs.getDouble("price"));
                session.put("scheduled_at", rs.getString("scheduled_at"));
                session.put("status", rs.getString("status"));
                session.put("duration", rs.getInt("duration"));
                list.add(session);
            }
        }
        return list;
    }
}