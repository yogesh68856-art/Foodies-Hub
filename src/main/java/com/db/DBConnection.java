package com.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // DB credentials - Localhost ke liye (Railway par ye badal jayenge)
    private static final String URL = "jdbc:mysql://localhost:3306/Food_management?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASSWORD = "yogesh68856@";

    public static Connection getConnection() {
        Connection con = null;
        try {
            // Force load Driver (WAR export ke baad ye line bahut jaruri hai)
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Har baar naya connection return karo taaki "Closed Connection" wala error na aaye
            con = DriverManager.getConnection(URL, USER, PASSWORD);
            
            System.out.println("Database Connected Successfully!"); 
        } catch (ClassNotFoundException e) {
            System.out.println("Bhai, MySQL Driver nahi mila! WEB-INF/lib check kar.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Database connection fail ho gaya. Password ya URL check kar.");
            e.printStackTrace();
        }
        return con;
    }

    // Is method ko Servlets mein 'try-with-resources' ke saath use karna best hai
    public static void closeConnection(Connection con) {
        try {
            if (con != null && !con.isClosed()) {
                con.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}