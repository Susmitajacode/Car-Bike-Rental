package com.rental.dao;

import com.rental.dbutil.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.rental.dto.Vehicle;


public class VehicleDAO {

    public boolean addVehicle(String name, String type, String model, double pricePerDay) throws SQLException {
        String sql = "INSERT INTO vehicles (name, type, model, price_per_day) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, type);
            ps.setString(3, model);
            ps.setDouble(4, pricePerDay);
            return ps.executeUpdate() == 1; // if one row is inseted then true value will be returened 
        }
    }
    
    

    // other methods: listVehicles, getVehicleById, updateStatus, etc.
    
    public List<Vehicle> getAllVehicles() throws SQLException { // returns list of all the vehicle objects 
        List<Vehicle> list = new ArrayList<>();//create sans empty arraylist fro retevial of the database 

        String sql = "SELECT * FROM vehicles";// dql command 
           // interface    //kept the drivermanager class in one utility class and then using it again and again 
        try (Connection conn = DBUtil.getConnection(); //(establishing the connection | connection | factory class )
             PreparedStatement ps = conn.prepareStatement(sql); //(
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Vehicle v = new Vehicle();

                v.setId(rs.getInt("id"));
                v.setName(rs.getString("name"));
                v.setType(rs.getString("type"));
                v.setModel(rs.getString("model"));
                v.setPricePerDay(rs.getDouble("price_per_day"));

                list.add(v);
            }
        }

        return list;
    }
}

//In JDBC, we normally need to write Class.forName() and DriverManager.getConnection() everywhere we need a DB connection.
//Instead of repeating this code in every servlet and DAO, I created a DBUtil class.
//DBUtil centralizes the database connection logic so I can simply call DBUtil.getConnection().
//This avoids repetition, follows the DRY principle, and makes my project easier to maintain.
//If database URL, user, or password changes, I update only DBUtil, not the entire project.
//
