package com.ips.controller;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.json.JSONObject;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.ips.dao.OrderDao;
import com.ips.pojo.CartItem;
import com.ips.pojo.Order;
import com.razorpay.RazorpayClient;

@Controller
public class CartController {

    private final OrderDao orderDao;

    public CartController(OrderDao orderDao) {
        this.orderDao = orderDao;
    }

    // =========================
    // CSRF METHODS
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
    // ADD TO CART
    // =========================
    @PostMapping("/add-to-cart")
    public String addToCart(HttpSession session, HttpServletRequest request) {

        if (!validateCSRF(request)) {
            return "redirect:/cart?error=csrf";
        }

        String productName = "ZingVita Moringa Powder";
        int price = 499;

        Map<String, CartItem> cart = getSessionCart(session);

        CartItem item = cart.get(productName);
        if (item == null) item = new CartItem(productName, price, 1);
        else item.setQty(item.getQty() + 1);

        cart.put(productName, item);
        session.setAttribute("cart", cart);

        return "redirect:/cart";
    }

    // =========================
    // UPDATE CART (FIXED → POST)
    // =========================
    @PostMapping("/update-cart")
    public String updateCart(
            @RequestParam String name,
            @RequestParam String action,
            HttpSession session,
            HttpServletRequest request) {

        if (!validateCSRF(request)) {
            return "redirect:/cart?error=csrf";
        }

        Map<String, CartItem> cart = getSessionCart(session);
        CartItem item = cart.get(name);

        if (item != null) {
            if ("increase".equals(action)) {
                item.setQty(item.getQty() + 1);

            } else if ("decrease".equals(action)) {
                if (item.getQty() > 1) item.setQty(item.getQty() - 1);
                else cart.remove(name);

            } else if ("remove".equals(action)) {
                cart.remove(name);
            }
        }

        session.setAttribute("cart", cart);
        return "redirect:/cart";
    }

    // =========================
    // VIEW CART
    // =========================
    @GetMapping("/cart")
    public String viewCart(HttpSession session, Model model) {

        Map<String, CartItem> cart = getSessionCart(session);

        int total = cart.values().stream()
                .mapToInt(i -> i.getPrice() * i.getQty())
                .sum();

        model.addAttribute("cart", cart);
        model.addAttribute("total", total);

        // CSRF TOKEN
        model.addAttribute("csrfToken", getCSRF(session));

        return "cart";
    }

    // =========================
    // CHECKOUT PAGE
    // =========================
    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model) {

        String username = (String) session.getAttribute("username");
        if (username == null) return "redirect:/login";

        Map<String, CartItem> cart = getSessionCart(session);
        if (cart.isEmpty()) return "redirect:/cart";

        int total = cart.values().stream()
                .mapToInt(i -> i.getPrice() * i.getQty())
                .sum();

        model.addAttribute("cart", cart);
        model.addAttribute("total", total);

        // CSRF TOKEN
        model.addAttribute("csrfToken", getCSRF(session));

        return "checkout";
    }

    // =========================
    // CREATE RAZORPAY ORDER
    // =========================
    @PostMapping("/razorpay-order")
    @ResponseBody
    public Map<String, Object> createRazorpayOrder(
            HttpSession session,
            HttpServletRequest request) {

        Map<String, Object> response = new HashMap<>();

        if (!validateCSRF(request)) {
            response.put("error", "CSRF validation failed");
            return response;
        }

        try {
            Map<String, CartItem> cart = getSessionCart(session);

            if (cart.isEmpty()) {
                response.put("error", "Cart is empty");
                return response;
            }

            int total = cart.values().stream()
                    .mapToInt(i -> i.getPrice() * i.getQty())
                    .sum();

            int amount = total * 100;

            RazorpayClient client = new RazorpayClient(
                    "rzp_test_SCAjXbL2NY6NCP",
                    "LrZUe947rhnYRaz7rMcreKJX" // ⚠️ move to config later
            );

            JSONObject options = new JSONObject();
            options.put("amount", amount);
            options.put("currency", "INR");
            options.put("receipt", "order_" + System.currentTimeMillis());

            com.razorpay.Order order = client.orders.create(options);

            response.put("orderId", order.get("id"));
            response.put("amount", amount);
            response.put("currency", "INR");

        } catch (Exception e) {
            e.printStackTrace();
            response.put("error", "Unable to create Razorpay order");
        }

        return response;
    }

    // =========================
    // PLACE ORDER
    // =========================
    @PostMapping("/place-order")
    public String placeOrder(
            @RequestParam String name,
            @RequestParam String contact,
            @RequestParam(required = false) String altContact,
            @RequestParam String email,
            @RequestParam String address,
            @RequestParam String landmark,
            @RequestParam String city,
            @RequestParam String pincode,
            @RequestParam("razorpay_payment_id") String paymentId,
            HttpSession session,
            HttpServletRequest request,
            Model model,
            RedirectAttributes redirectAttrs) {

        if (!validateCSRF(request)) {
            return "redirect:/checkout?error=csrf";
        }

        String username = (String) session.getAttribute("username");
        Map<String, CartItem> cart = getSessionCart(session);

        if (username == null || cart.isEmpty()) {
            redirectAttrs.addFlashAttribute("msg", "Session expired. Login again.");
            return "redirect:/login";
        }

        Order order = new Order();
        order.setUsername(username);
        order.setName(name);
        order.setContact(contact);
        order.setAltContact(altContact);
        order.setEmail(email);
        order.setAddress(address);
        order.setLandmark(landmark);
        order.setCity(city);
        order.setPincode(pincode);

        JSONObject cartJson = new JSONObject();
        for (CartItem item : cart.values()) {
            JSONObject obj = new JSONObject();
            obj.put("price", item.getPrice());
            obj.put("qty", item.getQty());
            cartJson.put(item.getName(), obj);
        }

        order.setCart(cartJson.toString());
        order.setRazorpayPaymentId(paymentId);

        boolean saved = orderDao.saveOrder(order);

        if (!saved) {
            model.addAttribute("msg", "Order not saved.");
            return "checkout";
        }

        session.removeAttribute("cart");

        model.addAttribute("msg", "Order placed successfully!");
        return "order-success";
    }

    // =========================
    // HELPER
    // =========================
    @SuppressWarnings("unchecked")
    private Map<String, CartItem> getSessionCart(HttpSession session) {

        Object cartObj = session.getAttribute("cart");
        Map<String, CartItem> cart = new HashMap<>();

        if (cartObj instanceof Map<?, ?>) {
            Map<?, ?> oldMap = (Map<?, ?>) cartObj;

            for (Map.Entry<?, ?> entry : oldMap.entrySet()) {
                String name = entry.getKey().toString();
                Object value = entry.getValue();

                if (value instanceof CartItem) {
                    cart.put(name, (CartItem) value);

                } else if (value instanceof Map<?, ?>) {
                    Map<?, ?> valMap = (Map<?, ?>) value;
                    int price = ((Number) valMap.get("price")).intValue();
                    int qty = ((Number) valMap.get("qty")).intValue();

                    cart.put(name, new CartItem(name, price, qty));
                }
            }
        }
        return cart;
    }
}