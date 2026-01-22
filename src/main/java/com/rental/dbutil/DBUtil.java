package com.rental.dbutil;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBUtil {

    private static final String URL = "jdbc:mysql://localhost:3307/carbike_bd";
    private static final String USER = "root";
    private static final String PASSWORD = "root";

    public static Connection getConnection() {
        Connection con = null;
        try {
        	     //loads the driver class 
            Class.forName("com.mysql.cj.jdbc.Driver"); //local driver 
             //   get the driver the connection to database 
            con = DriverManager.getConnection(URL, USER, PASSWORD);// getting the connections and establishing the connectionn 
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();// 
        }
        
        return con;// returning the connction if require the caller must close the connection 
    }
}



