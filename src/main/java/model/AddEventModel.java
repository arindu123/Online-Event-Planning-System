package model;

import java.time.YearMonth;

public class AddEventModel {
    private int id;
    private String eventType;
    private String packageName;
    private YearMonth  month;
    private int seats;
    private double price;
    private String venue;
   

    public AddEventModel(int id, String eventType, String packageName,YearMonth  month,int seats, double price, String venue) {
        this.id = id;
        this.eventType=eventType;
        this.packageName = packageName;
        this.seats = seats;
        this.price = price;
        this.venue= venue;
        this.month= month;
        
    }
 // Getters and setters
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getPackageName() {
		return packageName;
	}

	public void setPackageName(String packageName) {
		this.packageName = packageName;
	}

	public int getSeats() {
		return seats;
	}

	public void setSeats(int seats) {
		this.seats = seats;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public String getEventType() {
		return eventType;
	}
	public void setEventType(String eventType) {
		this.eventType = eventType;
	}
	public YearMonth  getMonth() {
		return month;
	}
	public void setMonth(YearMonth  month) {
		this.month = month;
	}
	public String getVenue() {
		return venue;
	}
	public void setVenue(String venue) {
		this.venue = venue;
	}
   
}
