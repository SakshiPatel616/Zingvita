package com.ips.controller;

import java.io.IOException;
import java.security.GeneralSecurityException;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ips.dao.UserInfoDao;
import com.ips.pojo.UserInfo;
import com.ips.utils.ConfigUtil;
import com.google.api.client.googleapis.auth.oauth2.GoogleAuthorizationCodeTokenRequest;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.googleapis.auth.oauth2.GoogleTokenResponse;
import com.google.api.client.googleapis.javanet.GoogleNetHttpTransport;
import com.google.api.client.json.jackson2.JacksonFactory;

@Controller
public class GoogleLoginController {

    @Autowired
    private UserInfoDao userInfoDao;

    private static final String CLIENT_ID =
            ConfigUtil.get("google.client.id");

    private static final String CLIENT_SECRET =
            ConfigUtil.get("google.client.secret");

    private static final String REDIRECT_URI =
            ConfigUtil.get("google.redirect.uri");

    // =========================
    // STEP 1: Redirect to Google
    // =========================
    @GetMapping("/googleLogin")
    public void googleLogin(HttpServletResponse response) throws IOException {

        String oauthUrl =
            "https://accounts.google.com/o/oauth2/v2/auth" +
            "?scope=openid%20email%20profile" +
            "&response_type=code" +
            "&client_id=" + CLIENT_ID +
            "&redirect_uri=" + REDIRECT_URI;

        response.sendRedirect(oauthUrl);
    }

    // =========================
    // STEP 2: Google Callback
    // =========================
    @GetMapping("/googleCallback")
    public void googleCallback(@RequestParam("code") String code,
                               HttpServletRequest request,
                               HttpServletResponse response) throws IOException {

        try {
            GoogleTokenResponse tokenResponse =
                new GoogleAuthorizationCodeTokenRequest(
                    GoogleNetHttpTransport.newTrustedTransport(),
                    JacksonFactory.getDefaultInstance(),
                    CLIENT_ID,
                    CLIENT_SECRET,
                    code,
                    REDIRECT_URI
                ).execute();

            GoogleIdToken idToken = tokenResponse.parseIdToken();

            if (idToken == null) {
                response.sendRedirect(request.getContextPath() + "/SignIn");
                return;
            }

            GoogleIdToken.Payload payload = idToken.getPayload();

            String email = payload.getEmail();
            String name = (String) payload.get("name");

            // =========================
            // Check user in DB (by email)
            // =========================
            UserInfo user = userInfoDao.getUserByUsername(email);

            if (user == null) {
                user = new UserInfo();
                user.setUsername(email);
                user.setPassword("GOOGLE_LOGIN");
                user.setRoles("user");
                userInfoDao.addNewUser(user);
            }

            // =========================
            // CREATE SESSION (IMPORTANT)
            // =========================
            HttpSession session = request.getSession(true);
            session.setAttribute("username", email);
            session.setAttribute("role", "user");

            // =========================
            // Redirect to Home
            // =========================
            response.sendRedirect(request.getContextPath() + "/home");

        } catch (GeneralSecurityException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/SignIn");
        }
    }
}
