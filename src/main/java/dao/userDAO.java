package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.user;
import util.DBConnection;

public class userDAO {

    public user login(String username, String password) {
    	
    	 System.out.println("USERNAME = " + username);
    	 System.out.println("PASSWORD = " + password);

        String sql =
            "SELECT * FROM users WHERE username=? AND password=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
            	
            	 System.out.println("USER DITEMUKAN");

                user u = new user();

                u.setId(rs.getInt("id"));
                u.setNama(rs.getString("nama"));
                u.setUsername(rs.getString("username"));

                return u;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean register(user u) {

        String sql =
            "INSERT INTO users(nama, username, password) VALUES (?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, u.getNama());
            ps.setString(2, u.getUsername());
            ps.setString(3, u.getPassword());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean usernameExists(String username) {

        String sql =
            "SELECT * FROM users WHERE username=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);

            ResultSet rs = ps.executeQuery();

            return rs.next();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}