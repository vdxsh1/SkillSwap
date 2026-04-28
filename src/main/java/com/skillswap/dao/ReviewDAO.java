package com.skillswap.dao;

import com.skillswap.models.Review;
import java.util.Map;
import java.util.HashMap;
import com.skillswap.utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReviewDAO {

    public boolean addReview(Review r) throws SQLException {
        String sql = "INSERT INTO reviews (session_id, tutor_id, learner_id, rating, comment) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, r.getSessionId());
            ps.setInt(2, r.getTutorId());
            ps.setInt(3, r.getLearnerId());
            ps.setInt(4, r.getRating());
            ps.setString(5, r.getComment());
            boolean result = ps.executeUpdate() > 0;
            if (result) updateAvgRating(r.getTutorId());
            return result;
        }
    }

    public List<Review> getReviewsForTutor(int tutorId) throws SQLException {
        String sql = "SELECT * FROM reviews WHERE tutor_id = ? ORDER BY created_at DESC";
        List<Review> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Review r = new Review();
                r.setReviewId(rs.getInt("review_id"));
                r.setTutorId(rs.getInt("tutor_id"));
                r.setLearnerId(rs.getInt("learner_id"));
                r.setRating(rs.getInt("rating"));
                r.setComment(rs.getString("comment"));
                list.add(r);
            }
        }
        return list;
    }

    private void updateAvgRating(int tutorId) throws SQLException {
        String sql = "UPDATE tutors SET avg_rating = (SELECT AVG(rating) FROM reviews WHERE tutor_id = ?) WHERE tutor_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ps.setInt(2, tutorId);
            ps.executeUpdate();
        }
    }
    public List<Map<String, Object>> getReviewsForTutorAsMap(int tutorId) throws SQLException {
        String sql = "SELECT * FROM reviews WHERE tutor_id = ? ORDER BY created_at DESC LIMIT 3";
        List<Map<String, Object>> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> r = new HashMap<>();
                r.put("reviewer_name", rs.getString("reviewer_name"));
                r.put("rating", rs.getInt("rating"));
                r.put("comment", rs.getString("comment"));
                list.add(r);
            }
        }
        return list;
    }
}