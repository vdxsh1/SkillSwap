package com.skillswap.models;

public class Tutor {
    private int tutorId;
    private String name;
    private String email;
    private String password;
    private String bio;
    private String skills;
    private double hourlyRate;
    private String mode;
    private String city;
    private double avgRating;

    public int getTutorId() { return tutorId; }
    public void setTutorId(int tutorId) { this.tutorId = tutorId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getBio() { return bio; }
    public void setBio(String bio) { this.bio = bio; }

    public String getSkills() { return skills; }
    public void setSkills(String skills) { this.skills = skills; }

    public double getHourlyRate() { return hourlyRate; }
    public void setHourlyRate(double hourlyRate) { this.hourlyRate = hourlyRate; }

    public String getMode() { return mode; }
    public void setMode(String mode) { this.mode = mode; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public double getAvgRating() { return avgRating; }
    public void setAvgRating(double avgRating) { this.avgRating = avgRating; }
}