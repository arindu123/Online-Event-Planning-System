package model;

public class CustermizedModel {

	private int id;
	private String type;
	private String date;
	private String venue;
	private String optinal;
	private String notes;
	private String attendees;
	private String totalCost;
	private String startTime;
	private String endTime;
	
	public CustermizedModel(int id, String type, String date, String venue, String optinal, String notes, String attendees, String totalCost, String startTime, String endTime) {
		super();
		this.id = id;
		this.type = type;
		this.date = date;
		this.venue = venue;
		this.optinal = optinal;
		this.notes = notes;
		this.attendees = attendees;
		this.totalCost = totalCost;
		this.startTime = startTime;
		this.endTime = endTime;
	}
	
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}

	public String getVenue() {
		return venue;
	}

	public void setVenue(String venue) {
		this.venue = venue;
	}

	public String getOptinal() {
		return optinal;
	}

	public void setOptinal(String optinal) {
		this.optinal = optinal;
	}

	public String getNotes() {
		return notes;
	}

	public void setNotes(String notes) {
		this.notes = notes;
	}

	public String getAttendees() {
		return attendees;
	}

	public void setAttendees(String attendees) {
		this.attendees = attendees;
	}

	public String getTotalCost() {
		return totalCost;
	}

	public void setTotalCost(String totalCost) {
		this.totalCost = totalCost;
	}

	public String getStartTime() {
		return startTime;
	}

	public void setStartTime(String startTime) {
		this.startTime = startTime;
	}

	public String getEndTime() {
		return endTime;
	}

	public void setEndTime(String endTime) {
		this.endTime = endTime;
	}

	

}
