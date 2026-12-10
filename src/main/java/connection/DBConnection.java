package connection;

/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
import java.sql.*;
/**
 *
 * @author Sephie
 */
public class DBConnection {
    private static final String port = "3310";
    private static final String databaseName = "SocialDB";
    private static final String userName = "root";
    private static final String password = "1234";

    public static Connection connect() {
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        String jdbcUrl = "jdbc:mysql://localhost:" + port + "/" + databaseName + "?user=" + userName + "&password=" + password+"&useSSL=false&allowPublicKeyRetrieval=true";
        return DriverManager.getConnection(jdbcUrl);
    } catch (ClassNotFoundException e) {
        throw new RuntimeException("JDBC Driver Not Found!", e);
    } catch (SQLException e) {
        throw new RuntimeException("Database Connection Failed: " + e.getMessage(), e);
    }
}


    public static void main(String[] args) {
        connect();
    }
}