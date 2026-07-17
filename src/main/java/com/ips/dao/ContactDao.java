package com.ips.dao;

import com.ips.pojo.Contact;

public interface ContactDao {
    boolean sendContactMail(Contact contact);
}
