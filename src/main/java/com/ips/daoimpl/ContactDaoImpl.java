package com.ips.daoimpl;

import com.ips.dao.ContactDao;
import com.ips.pojo.Contact;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Repository;

@Repository
public class ContactDaoImpl implements ContactDao {

    @Autowired
    private JavaMailSender mailSender;

    @Override
    public boolean sendContactMail(Contact contact) {

        try {
            SimpleMailMessage mail = new SimpleMailMessage();

            // Client email (receiver)
            mail.setTo("amazdotclick@gmail.com");

            mail.setSubject("New Contact Form Message");
            mail.setText(
                "Name: " + contact.getName() +
                "\nEmail: " + contact.getEmail() +
                "\n\nMessage:\n" + contact.getMessage()
            );

            mail.setFrom("amazdotclick@gmail.com");

            mailSender.send(mail);
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
