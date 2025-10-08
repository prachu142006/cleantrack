package com.cleantrack.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {
    private static Connection conn = null;

    public static Connection getConnection() {
        try {
            if (conn == null || conn.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/cleandb?serverTimezone=UTC",
                    "root", "14@prachu#2006"   // <-- change these
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}
