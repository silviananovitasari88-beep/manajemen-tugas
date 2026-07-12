package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    // Sesuaikan nama database kamu: manajemen_tugas
    private static final String URL = "jdbc:mysql://localhost:3306/manajemen_tugas";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            // Memanggil Driver MySQL (Wajib untuk Tomcat 10 / Jakarta)
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (Exception e) {
            System.out.println("❌ KONEKSI DATABASE GAGAL: " + e.getMessage());
            e.printStackTrace();
        }
        return conn;
    }
}