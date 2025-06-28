package services;

import java.util.List;
import model.AddEventModel;

public interface EventOperations {
    boolean insertData(String eventType, String packageName, String month, 
                      String seats, String price, String venue);
    List<AddEventModel> getById(String Id);
    List<AddEventModel> getAllEvent();
    boolean updateData(String id, String eventType, String packageName, 
                      String month, String seats, String price, String venue);
    boolean deleteData(String id);
}