package services;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import model.CustermizedModel;
import utils.DBConnection;

public class CustBookingController implements IBookingService{

	//connect DB
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	// insert data function
	
	public boolean insertdata(String type,String date,String venue,String optinal,String notes,String attendees,String totalCost ,String startTime, String endTime) {
		boolean isSuccess = false;
		try {
			con=DBConnection.getConnection();
	     	stmt = con.createStatement(); 

			
			
	        
	     	String sql = "insert into custermer_data values(0,'"+type+"','"+date+"','"+venue+"','"+optinal+"','"+notes+"','"+attendees+"','"+totalCost+"', '"+startTime+"','"+endTime+"')";
			
	     	int rs = stmt.executeUpdate(sql);
			
			if(rs>0)
			{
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
	
	public List<CustermizedModel> getById (String Id){
		
		int convertedid = Integer.parseInt(Id);
		ArrayList <CustermizedModel> custermer_data = new ArrayList <>();
		
		try {
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "SELECT * FROM custermer_data WHERE id = '" + convertedid + "'";

			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String type = rs.getString(2);
				String date= rs.getString(3);
			    String venue = rs.getString(4);
			    String optinal = rs.getString(5);
				String notes = rs.getString(6);
				String attendees = rs.getString(7);
				String totalCost = rs.getString(8);
				String startTime = rs.getString(9);
				String endTime = rs.getString(10);
				
				CustermizedModel bk = new CustermizedModel(id,type,date,venue,optinal,notes,attendees,totalCost,startTime,endTime);
				
				custermer_data.add(bk);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return custermer_data;
		
	}
	
	public List<CustermizedModel> getAlldata(){
		
		ArrayList <CustermizedModel> custermer_datas = new ArrayList <>();
     
		try {
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "select * from custermer_data";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String type = rs.getString(2);
				String date= rs.getString(3);
			    String venue = rs.getString(4);
			    String optinal = rs.getString(5);
				String notes = rs.getString(6);
				String attendees = rs.getString(7);
				String totalCost = rs.getString(8);
				String startTime = rs.getString(9);
				String endTime = rs.getString(10);
				
				CustermizedModel bk = new CustermizedModel(id,type,date,venue,optinal,notes,attendees,totalCost,startTime,endTime);
				
				custermer_datas.add(bk);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		return custermer_datas;
		
		
	}
	
	public boolean updatedata(String id,String type, String date, String venue,String optinal,String notes,String attendees,String totalCost,String startTime,String endTime) {
		
		boolean isSuccess = false;
	    Connection con = null;
	    
		try {
			con=DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "update custermer_data set type='"+type+"',date='"+date+"',venue='"+venue+"',optinal='"+optinal+"',notes='"+notes+"',attendees='"+attendees+"',totalCost='"+totalCost+"',startTime='"+startTime+"',endTime='"+endTime+"'"
					       + "where id = '"+id+"'";
			
			int rs = stmt.executeUpdate(sql);
			
			if(rs>0)
			{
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
	public boolean deletedata(String id) {
		int convID = Integer.parseInt(id);
		
		try {
			con= DBConnection.getConnection();
			stmt=con.createStatement();
			
			String sql = "delete from custermer_data where id = '"+convID+"'";
			
			int rs = stmt.executeUpdate(sql);
			if(rs>0)
			{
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
