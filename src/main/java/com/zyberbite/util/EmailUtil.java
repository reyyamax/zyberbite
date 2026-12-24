package com.zyberbite.util;

import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import java.util.Properties;

/**
 * Sends the account verification e-mail (SRS: Verification Mail Sending).
 *
 * Configure with a Gmail App Password (NOT your normal password):
 *   https://myaccount.google.com/apppasswords
 * Then set FROM and APP_PASSWORD below, or leave demo mode on to just log the link.
 */
public class EmailUtil {

    private static final String FROM = "your-email@gmail.com";
    private static final String APP_PASSWORD = "your-app-password";  // 16-char Gmail app password
    private static final boolean DEMO_MODE = true;  // true = print link to console instead of sending

    public static void sendVerification(String to, String name, String verifyLink) {
        if (DEMO_MODE) {
            System.out.println("\n========= [ZyberBite] VERIFICATION EMAIL (demo mode) =========");
            System.out.println("To: " + to);
            System.out.println("Hi " + name + ", verify your account here:");
            System.out.println(verifyLink);
            System.out.println("=============================================================\n");
            return;
        }
        try {
            Properties props = new Properties();
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");

            Session session = Session.getInstance(props, new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(FROM, APP_PASSWORD);
                }
            });

            MimeMessage msg = new MimeMessage(session);
            msg.setFrom(new InternetAddress(FROM, "ZyberBite"));
            msg.addRecipient(Message.RecipientType.TO, new InternetAddress(to));
            msg.setSubject("Verify your ZyberBite account");
            msg.setContent(
                "<h2>Welcome to ZyberBite, " + name + "!</h2>" +
                "<p>Please verify your account by clicking the link below:</p>" +
                "<p><a href='" + verifyLink + "'>Verify my account</a></p>" +
                "<p>If the button does not work, copy this URL: " + verifyLink + "</p>",
                "text/html; charset=utf-8");

            Transport.send(msg);
            System.out.println("Verification email sent to " + to);
        } catch (Exception e) {
            System.err.println("Email send failed: " + e.getMessage());
        }
    }
}
