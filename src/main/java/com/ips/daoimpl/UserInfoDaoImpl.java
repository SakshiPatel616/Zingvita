package com.ips.daoimpl;

import java.util.List;

import javax.transaction.Transactional;

import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.ips.dao.UserInfoDao;
import com.ips.pojo.UserInfo;

@Component
public class UserInfoDaoImpl implements UserInfoDao {

    @Autowired
    private SessionFactory sf;

    // =========================
    // Add new user safely
    // =========================
    @Override
    @Transactional
    public boolean addNewUser(UserInfo u) {

        System.out.println("STEP 2: DAO called");

        List<UserInfo> existing = sf.getCurrentSession()
                .createQuery("FROM UserInfo WHERE username = :username", UserInfo.class)
                .setParameter("username", u.getUsername())
                .list();

        System.out.println("Existing users count: " + existing.size());

        if (!existing.isEmpty()) {
            return false;
        }

        sf.getCurrentSession().save(u);
        System.out.println("User saved successfully!");

        return true;
    }
    // =========================
    // Check login credentials
    // =========================
    @Override
    @Transactional
    public UserInfo checkUserCredential(UserInfo u) {
        List<UserInfo> list = sf.getCurrentSession()
                .createQuery("FROM UserInfo WHERE username = :username AND password = :password", UserInfo.class)
                .setParameter("username", u.getUsername())
                .setParameter("password", u.getPassword())
                .list();

        return list.isEmpty() ? null : list.get(0);
    }

    // =========================
    // Count total users
    // =========================
    @Override
    @Transactional
    public int getTotalUsers() {
        Long count = (Long) sf.getCurrentSession()
                .createQuery("SELECT COUNT(u.id) FROM UserInfo u")
                .uniqueResult();
        return count.intValue();
    }
    
 // =========================
 // Get user by username (Google login)
 // =========================
 @Override
 @Transactional
 public UserInfo getUserByUsername(String username) {
     List<UserInfo> list = sf.getCurrentSession()
             .createQuery("FROM UserInfo WHERE username = :username", UserInfo.class)
             .setParameter("username", username)
             .list();

     return list.isEmpty() ? null : list.get(0);
 }

}
