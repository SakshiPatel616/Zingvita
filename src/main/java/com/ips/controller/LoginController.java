package com.ips.controller;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.*;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import javax.sql.DataSource;

import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.ips.dao.OrderDao;
import com.ips.daoimpl.UserInfoDaoImpl;
import com.ips.pojo.CartItem;
import com.ips.pojo.Order;
import com.ips.pojo.UserInfo;

@Controller
public class LoginController {

    @Autowired
    private UserInfoDaoImpl userDao;

    @Autowired
    private OrderDao orderDao;

    @Autowired
    private DataSource ds;

    // =========================
    // CSRF (STABLE VERSION)
    // =========================
    private String getCSRF(HttpSession session) {
        String token = (String) session.getAttribute("csrfToken");

        if (token == null) {
            token = UUID.randomUUID().toString();
            session.setAttribute("csrfToken", token);
        }
        return token;
    }

    private boolean validateCSRF(HttpServletRequest request) {
        String sessionToken = (String) request.getSession().getAttribute("csrfToken");
        String requestToken = request.getParameter("csrfToken");
        return sessionToken != null && sessionToken.equals(requestToken);
    }

    // =========================
    // PAGES
    // =========================
    @GetMapping("/")
    public String landingPage(HttpSession session, Model model) {
        model.addAttribute("csrfToken", getCSRF(session));
        return "landing";
    }

    @GetMapping("/SignIn")
    public String loginPage(HttpSession session, Model model) {
        model.addAttribute("csrfToken", getCSRF(session));
        return "SignIn";
    }

    @GetMapping("/SignUp")
    public String registerPage(HttpSession session, Model model) {
        model.addAttribute("csrfToken", getCSRF(session));
        return "SignUp";
    }

    // =========================
    // ADMIN LOGIN
    // =========================
    @GetMapping("/admin-login")
    public String adminLoginPage(HttpSession session, Model model) {
        model.addAttribute("csrfToken", getCSRF(session));
        return "admin-login";
    }

    @PostMapping("/checkAdmin")
    public String checkAdmin(@RequestParam String username,
                             @RequestParam String password,
                             HttpServletRequest request,
                             Model model) {

        if (!validateCSRF(request)) {
            return "redirect:/admin-login?error=csrf";
        }

        if ("admin".equalsIgnoreCase(username) && "admin123".equals(password)) {

            request.getSession().invalidate();
            HttpSession session = request.getSession(true);

            session.setAttribute("username", "admin");
            session.setAttribute("role", "admin");

            return "redirect:/admin-home";
        }

        model.addAttribute("msg", "Invalid admin credentials");
        return "admin-login";
    }

    // =========================
    // ADMIN DASHBOARD
    // =========================
    @GetMapping("/admin-home")
    public String adminHome(HttpSession session, Model model) {

        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            return "redirect:/admin-login";
        }

        model.addAttribute("csrfToken", getCSRF(session));

        List<Order> orders = new ArrayList<>();

        try (Connection conn = ds.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM orders");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Order order = new Order();

                order.setId(rs.getInt("id"));
                order.setUsername(rs.getString("username"));
                order.setName(rs.getString("name"));
                order.setContact(rs.getString("contact"));
                order.setAltContact(rs.getString("alt_contact"));
                order.setEmail(rs.getString("email"));
                order.setAddress(rs.getString("address"));
                order.setLandmark(rs.getString("landmark"));
                order.setCity(rs.getString("city"));
                order.setPincode(rs.getString("pincode"));
                order.setRazorpayPaymentId(rs.getString("razorpay_payment_id"));

                Map<String, CartItem> cartMap = new HashMap<>();
                String cartJsonStr = rs.getString("cart");

                if (cartJsonStr != null && !cartJsonStr.isEmpty()) {
                    JSONObject json = new JSONObject(cartJsonStr);

                    for (String key : json.keySet()) {
                        JSONObject item = json.getJSONObject(key);

                        cartMap.put(key, new CartItem(
                                key,
                                item.getInt("price"),
                                item.getInt("qty")
                        ));
                    }
                }

                order.setCartMap(cartMap);
                orders.add(order);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        model.addAttribute("orders", orders);
        return "admin-dashboard";
    }

    // =========================
    // USER LOGIN
    // =========================
    @PostMapping("/checkUser")
    public String checkUser(UserInfo u, HttpServletRequest request) {

        if (!validateCSRF(request)) {
            return "redirect:/SignIn?error=csrf";
        }

        if (u.getUsername() == null || !u.getUsername().matches("^[A-Za-z0-9._%+-]+@gmail\\.com$")) {
            return "redirect:/SignIn?error=email";
        }

        if (u.getPassword() == null || u.getPassword().length() < 8) {
            return "redirect:/SignIn?error=password";
        }

        UserInfo user = userDao.checkUserCredential(u);

        if (user == null) {
            return "redirect:/SignIn?error=invalid";
        }

        if (!"user".equalsIgnoreCase(user.getRoles())) {
            return "redirect:/SignIn?error=admin";
        }

        request.getSession().invalidate();
        HttpSession session = request.getSession(true);

        session.setAttribute("username", user.getUsername());
        session.setAttribute("role", user.getRoles());

        return "redirect:/home";
    }

    // =========================
    // REGISTER
    // =========================
    @PostMapping("/addNewUser")
    public String addNewUser(@RequestParam String username,
                             @RequestParam String password,
                             HttpServletRequest request) {

        if (!validateCSRF(request)) {
            return "redirect:/SignUp?error=csrf";
        }

        if (!username.matches("^[A-Za-z0-9._%+-]+@gmail\\.com$")) {
            return "redirect:/SignUp?error=invalidEmail";
        }

        if (password.length() < 8) {
            return "redirect:/SignUp?error=weakPassword";
        }

        UserInfo u = new UserInfo();
        u.setUsername(username);
        u.setPassword(password);
        u.setRoles("user");

        if (!userDao.addNewUser(u)) {
            return "redirect:/SignUp?error=exists";
        }

        return "redirect:/SignIn?success=created";
    }

    // =========================
    // LOGOUT (FIXED)
    // =========================
    @PostMapping("/logout")
    public String logout(HttpSession session, HttpServletRequest request) {

        if (!validateCSRF(request)) {
            return "redirect:/home?error=csrf";
        }

        if (session != null) session.invalidate();
        return "redirect:/SignIn";
    }
    // =========================
    // USER HOME
    // =========================
    @GetMapping({"/home", "/product", "/reviews", "/contact"})
    public String userHome(HttpServletRequest request, HttpSession session, Model model) {

        model.addAttribute("greeting",
                (session != null && session.getAttribute("username") != null)
                        ? "Hello, " + session.getAttribute("username")
                        : "Welcome, Guest!");

        // ✅ ADD THIS LINE (VERY IMPORTANT)
        model.addAttribute("csrfToken", getCSRF(session));

        String uri = request.getRequestURI();

        model.addAttribute("section",
                uri.contains("product") ? "product" :
                uri.contains("reviews") ? "reviews" :
                uri.contains("contact") ? "contact" : "home");

        return "home";
    }
    // =========================
    // PROFILE
    // =========================
    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {

        String username = (String) session.getAttribute("username");
        if (username == null) return "redirect:/SignIn";

        model.addAttribute("username", username);

        List<Order> orders = orderDao.getOrdersByUsername(username);

        for (Order order : orders) {

            Map<String, CartItem> cartMap = new HashMap<>();

            try {
                if (order.getCart() != null) {

                    JSONObject json = new JSONObject(order.getCart());

                    for (String key : json.keySet()) {
                        JSONObject item = json.getJSONObject(key);

                        cartMap.put(key, new CartItem(
                                key,
                                item.getInt("price"),
                                item.getInt("qty")
                        ));
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            order.setCartMap(cartMap);
        }

        model.addAttribute("orders", orders);
        return "profile";
    }

    // =========================
    // ADMIN LOGOUT
    // =========================
    @PostMapping("/admin-logout")
    public String adminLogout(HttpSession session, HttpServletRequest request) {

        if (!validateCSRF(request)) {
            return "redirect:/admin-home?error=csrf";
        }

        if (session != null) session.invalidate();
        return "redirect:/admin-login";
    }
}