package com.ips.pojo;

import java.util.HashMap;
import java.util.Map;

import javax.persistence.*;

@Entity
@Table(name = "orders")
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String username;
    private String name;
    private String contact;

    @Column(name = "alt_contact")
    private String altContact;

    private String email;
    private String address;
    private String landmark;
    private String city;
    private String pincode;

    @Column(length = 2000)
    private String cart;

    @Column(name = "razorpay_payment_id")
    private String razorpayPaymentId;

    // 🚨 MUST BE INITIALIZED
    @Transient
    private Map<String, CartItem> cartMap = new HashMap<>();

    // ---------- GETTERS & SETTERS ----------

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public String getAltContact() { return altContact; }
    public void setAltContact(String altContact) { this.altContact = altContact; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getLandmark() { return landmark; }
    public void setLandmark(String landmark) { this.landmark = landmark; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public String getPincode() { return pincode; }
    public void setPincode(String pincode) { this.pincode = pincode; }

    public String getCart() { return cart; }
    public void setCart(String cart) { this.cart = cart; }

    public String getRazorpayPaymentId() { return razorpayPaymentId; }
    public void setRazorpayPaymentId(String razorpayPaymentId) {
        this.razorpayPaymentId = razorpayPaymentId;
    }

    public Map<String, CartItem> getCartMap() { return cartMap; }
    public void setCartMap(Map<String, CartItem> cartMap) {
        this.cartMap = cartMap;
    }
}
