package com.r3sys.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class officer {
	
	public officer() {
		super();
		// TODO Auto-generated constructor stub
	}
	public officer(int offId, String offname, String offdepartment, String offcontact, String offemail,
			String offpassword) {
		super();
		this.offId = offId;
		this.offname = offname;
		this.offdepartment = offdepartment;
		this.offcontact = offcontact;
		this.offemail = offemail;
		this.offpassword = offpassword;
	}
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int offId;
	private String offname;
	private String offdepartment;
	private String offcontact;
	private String offemail;
	private String offpassword;
	public int getOffId() {
		return offId;
	}
	public void setOffId(int offId) {
		this.offId = offId;
	}
	public String getOffname() {
		return offname;
	}
	public void setOffname(String offname) {
		this.offname = offname;
	}
	public String getOffdepartment() {
		return offdepartment;
	}
	public void setOffdepartment(String offdepartment) {
		this.offdepartment = offdepartment;
	}
	public String getOffcontact() {
		return offcontact;
	}
	public void setOffcontact(String offcontact) {
		this.offcontact = offcontact;
	}
	public String getOffemail() {
		return offemail;
	}
	public void setOffemail(String offemail) {
		this.offemail = offemail;
	}
	public String getOffpassword() {
		return offpassword;
	}
	public void setOffpassword(String offpassword) {
		this.offpassword = offpassword;
	}
	@Override
	public String toString() {
		return "officer [offId=" + offId + ", offname=" + offname + ", offdepartment=" + offdepartment + ", offcontact="
				+ offcontact + ", offemail=" + offemail + ", offpassword=" + offpassword + "]";
	}
	
	
	

}
