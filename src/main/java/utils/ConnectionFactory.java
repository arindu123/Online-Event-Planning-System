package utils;

import java.sql.Connection;

public class ConnectionFactory {
	public static Connection getConnection() {
        return DBConnection.getConnection(); 
    }
}
