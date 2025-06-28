package services;


import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.Rate;
import utils.DBConnection;

public class RateDao {
	
	
	static String sql2="INSERT INTO rate(uId, rValue, rText, rDate, rDevice) VALUES (?, ?, ?, NOW(), ?);";
	static String sql3 = "SELECT * FROM rate;";
	static String sql4 = "select uEmail from user where uId =?;";
	static String sql5="select * from rate where uId =?;";
	static String sql6="update rate set rValue=?,rText=?, rDate=CURDATE(),rDevice =? where rId=?;";
	static String sqlDelete = "DELETE FROM rate WHERE rId = ?;";

	
	
	

	
	
	
	public static boolean insertOrUpdateRate(int userid, String rValue, String rText, String rDevice) {
	    boolean isSuccess = false;
	    Connection con = DBConnection.getConnection();

	    try {
	        // Check if user has already rated
	        PreparedStatement checkStmt = con.prepareStatement("SELECT rId FROM rate WHERE uId = ?");
	        checkStmt.setInt(1, userid);
	        ResultSet rs = checkStmt.executeQuery();

	        if (rs.next()) {
	            // User already rated, update the existing rating
	            int rId = rs.getInt("rId");
	            PreparedStatement updateStmt = con.prepareStatement(sql6);
	            updateStmt.setString(1, rValue);
	            updateStmt.setString(2, rText);
	            updateStmt.setString(3, rDevice);
	            updateStmt.setInt(4, rId);

	            int updateResult = updateStmt.executeUpdate();
	            isSuccess = updateResult > 0;

	        } else {
	            // No rating exists, insert a new one
	            PreparedStatement insertStmt = con.prepareStatement(sql2);
	            insertStmt.setInt(1, userid);
	            insertStmt.setString(2, rValue);
	            insertStmt.setString(3, rText);
	            insertStmt.setString(4, rDevice);

	            int insertResult = insertStmt.executeUpdate();
	            isSuccess = insertResult > 0;
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return isSuccess;
	}

	
	
	
	public static boolean upDateRate(int userid,String rId,String rValue,String rText,String rDevice) {
		
		boolean isSuccess=false;
		
		int raValue=Integer.parseInt(rValue);
		int raId=Integer.parseInt(rId);
		
		Connection con=DBConnection.getConnection();
		
		try {
			
			PreparedStatement st1=con.prepareStatement(sql6);
			st1.setInt(1, raValue);
			st1.setString(2, rText);
			st1.setString(3, rDevice);
			st1.setInt(4, raId);
			
			int rs1=st1.executeUpdate();
			if(rs1>0) {
				
				isSuccess=true;
			}
			
		} 
		
		
		catch (SQLException e) {
			
			e.printStackTrace();
		}
		
		
		
		
		
		
		
		
		
	
		
		return isSuccess;
	}
	
	
	
	
	
	
	
	
	// list all ratings
	
	public static List<Rate> listRating(){
		
		ArrayList<Rate> rateList = new ArrayList<>();
		
		Connection con = DBConnection.getConnection();
		try {
			PreparedStatement st1 = con.prepareStatement(sql3);
			ResultSet rs=st1.executeQuery();
			
			
			
			while(rs.next()) {
				int rId = rs.getInt("rId"); 
	            int uId = rs.getInt("uId");
	            int rValue = rs.getInt("rValue");
	            String rText = rs.getString("rText");
	            String rDate=rs.getString("rDate");
	            String rDevice = rs.getString("rDevice");
	            
	            PreparedStatement st2 = con.prepareStatement(sql4);
	            st2.setInt(1,uId);
	            
	            
	            ResultSet rs2 = st2.executeQuery();
	            String uEmail ="No email";
	            
	            if (rs2.next()) {
	                uEmail = rs2.getString("uEmail");
	            }

	           Rate rsRate = new Rate(rId, uId, rValue, rText, rDate, rDevice,uEmail);
	           rateList.add(rsRate);
	          
				
			}
			
			
			
			
		} catch (SQLException e) {
			
			e.printStackTrace();
		}
		
		
		return rateList;
	}
	
	
	
	public static List<Rate> getRateById(int id){
		
		ArrayList<Rate> myRate =new ArrayList<>();
		
		Connection con =DBConnection.getConnection();
		
		try {
			
			PreparedStatement st1=con.prepareStatement(sql5);
			st1.setInt(1, id);
			
			ResultSet rs1=st1.executeQuery();
			
			if(rs1.next()) {
				
				int rId = rs1.getInt("rId"); 
	            int uId = rs1.getInt("uId");
	            int rValue = rs1.getInt("rValue");
	            String rText = rs1.getString("rText");
	            String rDate=rs1.getString("rDate");
	            String rDevice = rs1.getString("rDevice");
	            
	            
	            PreparedStatement st2 = con.prepareStatement(sql4);
	            st2.setInt(1,uId);
	            
	            
	            ResultSet rs2 = st2.executeQuery();
	            String uEmail ="No email";
	            
	            if (rs2.next()) {
	                uEmail = rs2.getString("uEmail");
	            }

				
	            Rate idRate=new Rate(rId, uId, rValue, rText, rDate, rDevice, uEmail);
	            
	           myRate.add(idRate);
			}
			
			
			
			
		} 
		
		
		
		catch (SQLException e) {
		
			e.printStackTrace();
		}
		
		
		
		
		
		
		
		return myRate;
	}
	
	
	
	public static boolean deleteRate(String rId) {
	    boolean isSuccess = false;

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement st = con.prepareStatement(sqlDelete)) {

	        int raId = Integer.parseInt(rId);
	        st.setInt(1, raId);

	        int rs = st.executeUpdate();

	        if (rs > 0) {
	            isSuccess = true;
	        }
	    } catch (SQLException | NumberFormatException e) {
	        e.printStackTrace();
	    }

	    return isSuccess;
	}

	
	
	
	

}
