package services;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.EventModel;
import utils.DBConnection;

public class EventPaymentController {

	//Connect DB
	private static boolean isSuccess;
	private static Connection con=null;
	private static Statement stmt=null;
	private static ResultSet rs=null;
	
	//Insert Data Function
	public static boolean insertdata(String paymentMethod,String nameOnCard,String creditCardNumber,String expMonth,String expYear,String cvv) {
		
		boolean isSuccess = false;
		
		try {
			//DB Connection Call
			
			con= DBConnection.getConnection();
			stmt=con.createStatement();
			
			//SQL Query
			
			String sql="insert into payment values(0,'"+paymentMethod+"','"+nameOnCard+"','"+creditCardNumber+"','"+expMonth+"','"+expYear+"','"+cvv+"')";
			int rs = stmt.executeUpdate(sql);
			
			if(rs>0) {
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
	
	//GetById
	public static List<EventModel> getById (String Id){
		
		int convertedID = Integer.parseInt(Id);
		
		ArrayList <EventModel> payment = new ArrayList<>();
		
		try {
             //DB Connection Call
			
			con= DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from payment where id = '"+convertedID+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				
				int id = rs.getInt(1);
				String paymentMethod = rs.getString(2);
				String nameOnCard = rs.getString(3);
				String creditCardNumber = rs.getString(4);
			    String expMonth = rs.getString(5);
			    String expYear = rs.getString(6);
			    String cvv = rs.getString(7);
			    
			    EventModel et = new EventModel(id,paymentMethod,nameOnCard, creditCardNumber, expMonth, expYear, cvv);
			    payment.add(et);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return payment;
		
	}
	
	//GetAll Data
	
	public static List<EventModel> getAllEvent (){
		
		ArrayList <EventModel> payments = new ArrayList<>();
		
		try {
            //DB Connection Call
			
			con= DBConnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from payment";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				
				int id = rs.getInt(1);
				String paymentMethod = rs.getString(2);
				String nameOnCard = rs.getString(3);
				String creditCardNumber = rs.getString(4);
			    String expMonth = rs.getString(5);
			    String expYear = rs.getString(6);
			    String cvv = rs.getString(7);
			    
			    EventModel et = new EventModel(id,paymentMethod,nameOnCard, creditCardNumber, expMonth, expYear, cvv);
			    payments.add(et);
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return payments;
		
	
	}
	
	//Update Data
	public static boolean updatedata(int id,String paymentMethod,String nameOnCard,String creditCardNumber,String expMonth,String expYear,String cvv) {
		
		try {
            //DB Connection Call
			
			con= DBConnection.getConnection();
			stmt=con.createStatement();
			
			//SQL Query
			String sql = "update payment set paymentMethod='"+paymentMethod+"',nameOnCard='"+nameOnCard+"',creditCardNumber='"+creditCardNumber+"',expMonth='"+expMonth+"',expYear='"+expYear+"',cvv='"+cvv+"'"
			              +"where id='"+id+"'";
			
			int rs = stmt.executeUpdate(sql);
			if(rs>0) {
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
	
	//Delete Data 
	
	public static boolean deletedata(String id) {
		
		int convID = Integer.parseInt(id);
		
		try {
            //DB Connection Call
			
			con= DBConnection.getConnection();
			stmt=con.createStatement();
			
			//SQL Query
			String sql = "delete from payment where id= '"+convID+"'";
			
			int rs = stmt.executeUpdate(sql);
			if(rs>0) {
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
	
}
