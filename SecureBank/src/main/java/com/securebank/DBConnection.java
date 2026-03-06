package com.securebank;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        try {

            System.out.println("Trying to connect to database...");

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/securebank?useSSL=false&serverTimezone=UTC",
                    "root",
                    ""
            );

            System.out.println("Database Connected Successfully!");
            return con;

        } catch (Exception e) {

            System.out.println("DATABASE CONNECTION FAILED!");
            e.printStackTrace();
        }

        return null;
    }
}