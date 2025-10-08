package com.cleantrack.dao;

import com.cleantrack.model.user;
import com.cleantrack.util.DBConnect;
import com.cleantrack.util.passwordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class userDAO {
    public boolean register(user u) throws Exception {
        String sql = "INSERT INTO users(name, email, phone, password) VALUES (?, ?, ?, ?)";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPhone());
            // store hashed password
            ps.setString(4, passwordUtil.hash(u.getPassword()));
            return ps.executeUpdate() == 1;
        }
    }

    public user login(String email, String password) throws Exception {
        String sql = "SELECT id, name, email, phone, password FROM users WHERE email = ?";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String storedHash = rs.getString("password");
                    String providedHash = passwordUtil.hash(password);
                    if (storedHash.equals(providedHash)) {
                        user u = new user();
                        u.setId(rs.getInt("id"));
                        u.setName(rs.getString("name"));
                        u.setEmail(rs.getString("email"));
                        u.setPhone(rs.getString("phone"));
                        return u;
                    }
                }
            }
        }
        return null;
    }
}
