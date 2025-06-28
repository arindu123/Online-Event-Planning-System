package model;

public class User {
	
	private int uId;
	private String uName;
	private String uEmail;
	private String uPassword;
	private String uRole;
	private String uPhone;
	
		

	public User(int uId, String uName, String uEmail, String uPassword, String uRole, String uPhone) {
		super();
		this.uId = uId;
		this.uName = uName;
		this.uEmail = uEmail;
		this.uPassword = uPassword;
		this.uRole = uRole;
		this.uPhone = uPhone;
	}


	public int getuId() {
		return uId;
	}


	public String getuName() {
		return uName;
	}



	public String getuEmail() {
		return uEmail;
	}


	public String getuPassword() {
		return uPassword;
	}


	public String getuRole() {
		return uRole;
	}

	public String getuPhone() {
		return uPhone;
	}
	
	
}
