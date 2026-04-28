package com.skillswap.dao;

import com.skillswap.models.Tutor;
import com.skillswap.utils.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TutorDAO {

    public boolean registerTutor(Tutor t) throws SQLException {
        String sql = "INSERT INTO tutors (name, email, password, bio, skills, hourly_rate, mode, city) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, t.getName());
            ps.setString(2, t.getEmail());
            ps.setString(3, t.getPassword());
            ps.setString(4, t.getBio());
            ps.setString(5, t.getSkills());
            ps.setDouble(6, t.getHourlyRate());
            ps.setString(7, t.getMode());
            ps.setString(8, t.getCity());
            return ps.executeUpdate() > 0;
        }
    }

    public Tutor loginTutor(String email, String password) throws SQLException {
        String sql = "SELECT * FROM tutors WHERE email = ? AND password = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Tutor t = new Tutor();
                t.setTutorId(rs.getInt("tutor_id"));
                t.setName(rs.getString("name"));
                t.setEmail(rs.getString("email"));
                t.setSkills(rs.getString("skills"));
                t.setHourlyRate(rs.getDouble("hourly_rate"));
                t.setMode(rs.getString("mode"));
                t.setCity(rs.getString("city"));
                t.setAvgRating(rs.getDouble("avg_rating"));
                return t;
            }
        }
        return null;
    }

    public List<Tutor> searchTutors(String skill, String city, String mode) throws SQLException {
        String sql = "SELECT * FROM tutors WHERE skills LIKE ? AND city LIKE ? AND (mode = ? OR mode = 'both')";
        List<Tutor> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + skill + "%");
            ps.setString(2, "%" + city + "%");
            ps.setString(3, mode);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Tutor t = new Tutor();
                t.setTutorId(rs.getInt("tutor_id"));
                t.setName(rs.getString("name"));
                t.setEmail(rs.getString("email"));
                t.setSkills(rs.getString("skills"));
                t.setHourlyRate(rs.getDouble("hourly_rate"));
                t.setMode(rs.getString("mode"));
                t.setCity(rs.getString("city"));
                t.setAvgRating(rs.getDouble("avg_rating"));
                list.add(t);
            }
        }
        return list;
    }
    public List<Tutor> getAllTutors() throws SQLException {
        String sql = "SELECT * FROM tutors ORDER BY avg_rating DESC LIMIT 50";
        List<Tutor> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Tutor t = new Tutor();
                t.setTutorId(rs.getInt("tutor_id"));
                t.setName(rs.getString("name"));
                t.setEmail(rs.getString("email"));
                t.setSkills(rs.getString("skills"));
                t.setHourlyRate(rs.getDouble("hourly_rate"));
                t.setMode(rs.getString("mode"));
                t.setCity(rs.getString("city"));
                t.setBio(rs.getString("bio"));
                t.setAvgRating(rs.getDouble("avg_rating"));
                list.add(t);
            }
        }
        return list;
    }
    public Tutor getTutorById(int tutorId) throws SQLException {
        String sql = "SELECT * FROM tutors WHERE tutor_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, tutorId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Tutor t = new Tutor();
                t.setTutorId(rs.getInt("tutor_id"));
                t.setName(rs.getString("name"));
                t.setEmail(rs.getString("email"));
                t.setSkills(rs.getString("skills"));
                t.setHourlyRate(rs.getDouble("hourly_rate"));
                t.setMode(rs.getString("mode"));
                t.setCity(rs.getString("city"));
                t.setAvgRating(rs.getDouble("avg_rating"));
                return t;
            }
        }
        return null;
    }
}
