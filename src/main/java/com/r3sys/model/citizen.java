package com.r3sys.model;


import javax.persistence.Entity;

import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;
@Entity
@Component
public class citizen {
	
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int citiId;
	private String citiName;
	private String citiaddress;
	private String citiaadharNumber;
	private String citiemail;
	private String citipassword;
	public int getCitiId() {
		return citiId;
	}
	public void setCitiId(int citiId) {
		this.citiId = citiId;
	}
	public String getCitiName() {
		return citiName;
	}
	public void setCitiName(String citiName) {
		this.citiName = citiName;
	}
	public String getCitiaddress() {
		return citiaddress;
	}
	public void setCitiaddress(String citiaddress) {
		this.citiaddress = citiaddress;
	}
	public String getCitiaadharNumber() {
		return citiaadharNumber;
	}
	public void setCitiaadharNumber(String citiaadharNumber) {
		this.citiaadharNumber = citiaadharNumber;
	}
	public String getCitiemail() {
		return citiemail;
	}
	public void setCitiemail(String citiemail) {
		this.citiemail = citiemail;
	}
	public String getCitipassword() {
		return citipassword;
	}
	public void setCitipassword(String citipassword) {
		this.citipassword = citipassword;
	}
	public citizen(int citiId, String citiName, String citiaddress, String citiaadharNumber, String citiemail,
			String citipassword) {
		super();
		this.citiId = citiId;
		this.citiName = citiName;
		this.citiaddress = citiaddress;
		this.citiaadharNumber = citiaadharNumber;
		this.citiemail = citiemail;
		this.citipassword = citipassword;
	}
	public citizen() {
		super();
		// TODO Auto-generated constructor stub
	}
	@Override
	public String toString() {
		return "citizen [citiId=" + citiId + ", citiName=" + citiName + ", citiaddress=" + citiaddress
				+ ", citiaadharNumber=" + citiaadharNumber + ", citiemail=" + citiemail + ", citipassword="
				+ citipassword + "]";
	}
	
	
}
