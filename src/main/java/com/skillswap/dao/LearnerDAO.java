package com.skillswap.dao;

import com.skillswap.models.Learner;
import com.skillswap.utils.DBConnection;
import java.sql.*;

public class LearnerDAO {

    public boolean registerLearner(Learner l) throws SQLException {
        String sql = "INSERT INTO learners (name, email, password, city) VALUES (?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, l.getName());
            ps.setString(2, l.getEmail());
            ps.setString(3, l.getPassword());
            ps.setString(4, l.getCity());
            return ps.executeUpdate() > 0;
        }
    }

    public Learner loginLearner(String email, String password) throws SQLException {
        String sql = "SELECT * FROM learners WHERE email = ? AND password = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Learner l = new Learner();
                l.setLearnerId(rs.getInt("learner_id"));
                l.setName(rs.getString("name"));
                l.setEmail(rs.getString("email"));
                l.setCity(rs.getString("city"));
                return l;
            }
        }
        return null;
    }
}