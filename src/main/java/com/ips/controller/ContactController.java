package com.ips.controller;

import com.ips.dao.ContactDao;
import com.ips.pojo.Contact;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ContactController {

    @Autowired
    private ContactDao contactDao;

    // Only POST mapping for contact form
    @PostMapping("/contact")
    public String submitContact(Contact contact, RedirectAttributes redirectAttributes) {
        boolean status = contactDao.sendContactMail(contact);

        if (status) {
            redirectAttributes.addFlashAttribute("success", "Message sent successfully!");
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to send message.");
        }

     // ✅ Redirect to clean URL (no #)
        return "redirect:/contact";
    }
}
