package services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.User;
import utils.DBConnection;

public class UserDao {
    
    // Method to validate user credentials
    public static List<User> validateUser(String uEmail, String uPassword) {
        ArrayList<User> user = new ArrayList<>();
        
        try {
            Connection con = DBConnection.getConnection();
            
            // SQL query to find user with matching email and password
            String sql = "SELECT * FROM user WHERE uEmail=? AND uPassword=?";
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, uEmail);
            stmt.setString(2, uPassword);
            
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt("uId");
                String name = rs.getString("uName");
                String email = rs.getString("uEmail");
                String phone = rs.getString("uPhone");
                String password = rs.getString("uPassword");
                String role = rs.getString("uRole");
                
                User u = new User(id, name, email, password, role, phone);
                user.add(u);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        // Return null if no user found, otherwise return user list
        return user.isEmpty() ? null : user;
    }
    
    // Method to get user by ID
    public static List<User> getUserById(String userId) {
        ArrayList<User> user = new ArrayList<>();
        
        try {
            Connection con = DBConnection.getConnection();
            
            String sql = "SELECT * FROM user WHERE uId=?";
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setInt(1, Integer.parseInt(userId));
            
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                int id = rs.getInt("uId");
                String name = rs.getString("uName");
                String email = rs.getString("uEmail");
                String phone = rs.getString("uPhone");
                String password = rs.getString("uPassword");
                String role = rs.getString("uRole");
                
                User u = new User(id, name, email, password, role, phone);
                user.add(u);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return user;
    }
    
    // Method to update user profile
    public static boolean updateUser(String id, String name, String email,String password, String phone) {
        boolean isSuccess = false;
        
        try {
            Connection con = DBConnection.getConnection();
            
            String sql = "UPDATE user SET uName=?, uEmail=?, uPassword=? , uPhone=? WHERE uId=?";
            PreparedStatement stmt = con.prepareStatement(sql);
            
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, password);
            stmt.setInt(5, Integer.parseInt(id));
            
            int rowsAffected = stmt.executeUpdate();
            
            isSuccess = rowsAffected > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return isSuccess;
    }
    
    // Method to delete user account
    public static boolean deleteUser(String id) {
        boolean isSuccess = false;
        
        try {
            Connection con = DBConnection.getConnection();
            
            String sql = "DELETE FROM user WHERE uId=?";
            PreparedStatement stmt = con.prepareStatement(sql);
            
            stmt.setInt(1, Integer.parseInt(id));
            
            int rowsAffected = stmt.executeUpdate();
            
            isSuccess = rowsAffected > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return isSuccess;
    }
    
    // Method to insert new customer
    public static boolean insertCustomer(String uName, String uEmail,  String uPassword, String uPhone, String uRole) {
        boolean isSuccess = false;
        
        try {
            Connection con = DBConnection.getConnection();
            
            String sql = "INSERT INTO user (uName, uEmail,  uPassword,uPhone, uRole) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmt = con.prepareStatement(sql);
            
            stmt.setString(1, uName);
            stmt.setString(2, uEmail);
            stmt.setString(3, uPhone);
            stmt.setString(4, uPassword);
            stmt.setString(5, uRole);
            
            int rowsAffected = stmt.executeUpdate();
            
            isSuccess = rowsAffected > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return isSuccess;
    }
}