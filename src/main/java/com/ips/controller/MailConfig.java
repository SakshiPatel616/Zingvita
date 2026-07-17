package com.ips.controller;

import java.util.Properties;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.JavaMailSenderImpl;

@Configuration
public class MailConfig {

    @Bean
    public JavaMailSender javaMailSender() {

        JavaMailSenderImpl mailSender = new JavaMailSenderImpl();

        // MAILJET SMTP SETTINGS
        mailSender.setHost("smtp.mailjet.com");
        mailSender.setPort(587);

        // Replace with Mailjet keys
        mailSender.setUsername("3766bcd082dcd6c3fadb286f1e807ed9");
        mailSender.setPassword("7238bbeaf70623be88475c42a25d2908");

        Properties props = mailSender.getJavaMailProperties();
        props.put("mail.transport.protocol", "smtp");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.debug", "true");

        return mailSender;
    }
}
