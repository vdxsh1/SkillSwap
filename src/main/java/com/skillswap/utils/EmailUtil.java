package com.skillswap.utils;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;

public class EmailUtil {

    private static final String FROM_EMAIL = "skillswapplus@gmail.com";
    private static final String PASSWORD = "iuyo porh ehmw dzzo";

    public static void sendWelcomeEmail(String toEmail, String name, String role) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(FROM_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Welcome to SkillSwap+ 🎓");

            String body = "<div style='font-family: DM Sans, sans-serif; max-width: 500px; margin: auto;'>"
                + "<h2 style='color: #1D9E75;'>Welcome to SkillSwap+, " + name + "!</h2>"
                + "<p>You've successfully registered as a <strong>" + role + "</strong>.</p>"
                + "<p>SkillSwap+ connects students who want to learn with peers who can teach — affordable, personal, and one on one.</p>"
                + (role.equals("tutor")
                    ? "<p>Your profile is now live! Learners can find you and book sessions.</p>"
                    : "<p>Start searching for tutors in your city or online right now!</p>")
                + "<br><p style='color: #888;'>Happy learning,<br><strong>The SkillSwap+ Team</strong></p>"
                + "</div>";

            message.setContent(body, "text/html; charset=utf-8");
            Transport.send(message);

        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }
    public static void sendBookingEmail(String toEmail, String learnerName, String tutorName, String subject) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(FROM_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Session Booked! 🎓");

            String body = "<div style='font-family: DM Sans, sans-serif; max-width: 500px; margin: auto;'>"
                + "<h2 style='color: #1D9E75;'>Session Confirmed!</h2>"
                + "<p>Hey <strong>" + learnerName + "</strong>,</p>"
                + "<p>Your session for <strong>" + subject + "</strong> with tutor <strong>" + tutorName + "</strong> has been booked!</p>"
                + "<p>Your tutor will reach out to confirm the details shortly.</p>"
                + "<br><p style='color: #888;'>Happy learning,<br><strong>The SkillSwap+ Team</strong></p>"
                + "</div>";

            message.setContent(body, "text/html; charset=utf-8");
            Transport.send(message);
        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }

    public static void sendBookingNotificationToTutor(String toEmail, String tutorName, String learnerName, String subject) {
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(FROM_EMAIL, PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(FROM_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("New Booking Request! 📚");

            String body = "<div style='font-family: DM Sans, sans-serif; max-width: 500px; margin: auto;'>"
                + "<h2 style='color: #1D9E75;'>You have a new booking!</h2>"
                + "<p>Hey <strong>" + tutorName + "</strong>,</p>"
                + "<p><strong>" + learnerName + "</strong> has booked your session for <strong>" + subject + "</strong>!</p>"
                + "<p>Log in to SkillSwap+ to confirm and get in touch with your learner.</p>"
                + "<br><p style='color: #888;'>Keep teaching,<br><strong>The SkillSwap+ Team</strong></p>"
                + "</div>";

            message.setContent(body, "text/html; charset=utf-8");
            Transport.send(message);
        } catch (MessagingException e) {
            e.printStackTrace();
        }
    }
}