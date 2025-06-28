package services;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.YearMonth;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.List;

import utils.DBConnection;
import model.AddEventModel;

//DB Connection
public class AddEventController implements EventOperations{
	
	private static Connection con=null;
	private static Statement stmt= null;
	private static ResultSet rs = null;
	private static boolean isSuccess;
	
	//Insert Data Function
	public boolean insertData(String eventType, String packageName, String month, String seats, String price, String venue) {
		boolean isSuccess= false;
		try {
			// --- Validate the Month ---
            YearMonth selectedMonth = YearMonth.parse(month); 
            YearMonth currentMonth = YearMonth.now();

            if (selectedMonth.isBefore(currentMonth)) {
               
                return false;  
            }
			
			//DB CONNECTION CALL
			con = DBConnection.getConnection();
			stmt= con.createStatement();
			
			//SQL Query
			String sql = "INSERT INTO add_event_packages (eventType, packageName, month,seats, price,venue) VALUES (?,?,?,?,?,?)";
	        
			PreparedStatement pstmt = con.prepareStatement(sql);

	        // Set parameter values
	        pstmt.setString(1, eventType);
	        pstmt.setString(2, packageName);
	        YearMonth yearMonth = YearMonth.parse(month);
	        pstmt.setString(3, yearMonth.toString());
	        pstmt.setInt(4, Integer.parseInt(seats));
	        pstmt.setDouble(5, Double.parseDouble(price));
	        pstmt.setString(6, venue);
	      

	        int rs = pstmt.executeUpdate();

	        if (rs > 0) {
	            isSuccess = true;
	        }
	        else {
	        	isSuccess = false;
	        }
	    }
			catch (DateTimeParseException e) {
				System.out.println("Invalid month format: " + month);
				e.printStackTrace();
			}
			catch (Exception e) {
				System.out.println("Insert failed:");
				e.printStackTrace();
			}
	    	return isSuccess;
	}
	
	public List<AddEventModel> getById(String Id){
		int convertedID = Integer.parseInt(Id);
		
		ArrayList<AddEventModel> event = new ArrayList<>();
		
		try {
			//DB CONNECTION
			con= DBConnection.getConnection();
			stmt= con.createStatement();
			
			//Query
			String sql= "select * from add_event_packages where id ='"+convertedID+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String eventType= rs.getString(2);
				String packageName= rs.getString(3);
				String monthStr = rs.getString(4);        
				YearMonth month = YearMonth.parse(monthStr);
				int seats= rs.getInt(5);
				double price= rs.getDouble(6);
				String venue= rs.getString(7);
			
				
				AddEventModel addEvent =new AddEventModel(id,eventType, packageName, month,seats, price,venue);
				event.add(addEvent);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return event;
	}
	
	public List<AddEventModel> getAllEvent(){
		ArrayList<AddEventModel> events = new ArrayList<>();
		
		try {
			//DB CONNECTION
			con= DBConnection.getConnection();
			stmt= con.createStatement();
			
			//Query
			String sql= "select * from add_event_packages";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String eventType= rs.getString(2);
				String packageName= rs.getString(3);
				String monthStr = rs.getString(4);        
				YearMonth month = YearMonth.parse(monthStr);
				int seats= rs.getInt(5);
				double price= rs.getDouble(6);
				String venue= rs.getString(7);
				
				AddEventModel addEvent =new AddEventModel(id,eventType, packageName, month,seats, price,venue);
				events.add(addEvent);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return events;
	}
	
	//UPDATE DATA
	public boolean updateData(String id, String eventType, String packageName, String month, String seats, String price, String venue) {
	    boolean isSuccess = false;
	    Connection con = null;
	    PreparedStatement pstmt = null;

	    try {
	    	
	    	// --- Validate the Month ---
            YearMonth selectedMonth = YearMonth.parse(month);
            YearMonth currentMonth = YearMonth.now();

            if (selectedMonth.isBefore(currentMonth)) {
                System.out.println("Validation Failed: Cannot select past month.");
                return false;  // Do not proceed with DB insert
            }
            
	        // DB CONNECTION
	        con = DBConnection.getConnection();

	        String sql = "UPDATE add_event_packages SET eventType = ?, packageName = ?, month = ?, seats = ?, price = ?, venue = ? WHERE id = ?";

	        // PREPARED STATEMENT
	        pstmt = con.prepareStatement(sql);
	       
	        pstmt.setString(1, eventType);
	        pstmt.setString(2, packageName);
	        YearMonth yearMonth = YearMonth.parse(month);
	        pstmt.setString(3, yearMonth.toString());
	        pstmt.setInt(4, Integer.parseInt(seats));
	        pstmt.setDouble(5, Double.parseDouble(price));
	        pstmt.setString(6, venue);
	        pstmt.setInt(7, Integer.parseInt(id));

	        int rs = pstmt.executeUpdate();

	        if (rs > 0) {
	            isSuccess = true;
	        }
	        else {
	        	isSuccess = false;
	        }
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//DELETE DATA
	public boolean deleteData(String id) {
		int convID = Integer.parseInt(id);
		try {
			//DB CONNECTION
			con= DBConnection.getConnection();
			stmt= con.createStatement();
			
			String sql="delete from add_event_packages where id = '"+convID+"'";
			
			int rs = stmt.executeUpdate(sql);

	        if (rs > 0) {
	            isSuccess = true;
	        }
	        else {
	        	isSuccess = false;
	        }
		}
		
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	 
}    


