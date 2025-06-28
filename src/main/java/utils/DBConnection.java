package utils;

import java.sql.DriverManager;
import com.mysql.jdbc.Connection;

public class DBConnection {
	private static String url= "jdbc:mysql://localhost:3306/event_planning_db?useSSL=false";
	private static String user= "root";
	private static String pass= "1234";
	
	private static Connection con;
	
	public static Connection getConnection() {
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con = (Connection) DriverManager.getConnection(url,user,pass);
		}
		catch(Exception e) {
			System.out.println("Database Not Connect :");
		}
		return con;
	}
	
}
