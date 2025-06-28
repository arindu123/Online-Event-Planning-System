package services;

import java.util.List;

import model.CustermizedModel;

public interface IBookingService {
	 boolean insertdata(String type, String date, String venue, String optinal, 
             String notes, String attendees, String totalCost, 
             String startTime, String endTime);

	 boolean updatedata(String id, String type, String date, String venue, 
             String optinal, String notes, String attendees, 
             String totalCost, String startTime, String endTime);

	 boolean deletedata(String id);

	 List<CustermizedModel> getById(String Id);

	 List<CustermizedModel> getAlldata();
}
