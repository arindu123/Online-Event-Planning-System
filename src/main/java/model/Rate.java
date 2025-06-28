package model;

public class Rate {
	
	private int rId;
	private int uId ;
	private int rValue;  //rate value
	private String rText;   //description
	private String rDate;  //rated date
	private String rDevice;  //rated device
	private String uEmail;
	
	
	
	
	




	public Rate(int rId, int uId, int rValue, String rText, String rDate, String rDevice, String uEmail) {
		super();
		this.rId = rId;
		this.uId = uId;
		this.rValue = rValue;
		this.rText = rText;
		this.rDate = rDate;
		this.rDevice = rDevice;
		this.uEmail = uEmail;
	}


	public int getrId() {
		return rId;
	}


	public int getuId() {
		return uId;
	}


	public int getrValue() {
		return rValue;
	}


	public String getrText() {
		return rText;
	}


	public String getrDate() {
		return rDate;
	}


	public String getrDevice() {
		return rDevice;
	}


	public String getuEmail() {
		return uEmail;
	}


	
	




	
	
	
	

}
