 package com.cleantrack.dao;

import com.cleantrack.util.DBConnect;
import com.cleantrack.util.passwordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class adminDAO {
    public boolean login(String username, String password) throws Exception {
        String sql = "SELECT password FROM admins WHERE username = ?";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String stored = rs.getString("password");
                    // If you stored plain admin password in DB, remove hashing below.
                    // If you used hashing for admin password too:
                    String provided = passwordUtil.hash(password);
                    return stored.equals(provided);
                }
            }
        }
        return false;
    }
}
