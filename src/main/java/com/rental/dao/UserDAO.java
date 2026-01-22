package com.rental.dao;

import com.rental.dbutil.DBUtil;
import java.sql.*;


 // DAO class responsible for user related DB operations.Methods handle exceptions internally and return simple success values.
 
public class UserDAO {

    
    //  Register 
     
    public boolean register(String name, String email, String password) {
        String sql = "INSERT INTO users (name, email, password) VALUES (?, ?, ?)";// placeholder values 

        // try-with-resources ensures Connection/PreparedStatement are closed automatically
                             //using this place of 
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);

            // executeUpdate returns number of rows affected; 1 means success
            return ps.executeUpdate() == 1;//boolena as a return type | 

        } catch (Exception e) {
            // log error for debugging (do not rethrow to keep servlet simple)
            e.printStackTrace();
            return false;
        }
    }

    
      //Login.
     
    public int login(String email, String password) {
        String sql = "SELECT id FROM users WHERE email = ? AND password = ?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) // 
            {
                if (rs.next()) {
                    return rs.getInt("id");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return -1;
    }
}
