package com.r3sys.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class responses {
	
	public responses() {
		super();
		// TODO Auto-generated constructor stub
	}
	public responses(int resId, String rtiRequestId, String offcontact, String responseText, String responseDate) {
		super();
		this.resId = resId;
		this.rtiRequestId = rtiRequestId;
		this.offcontact = offcontact;
		this.responseText = responseText;
		this.responseDate = responseDate;
	}
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int resId;
	private String rtiRequestId;
	private String offcontact;
	private String responseText;
	private String responseDate;
	public int getResId() {
		return resId;
	}
	public void setResId(int resId) {
		this.resId = resId;
	}
	public String getRtiRequestId() {
		return rtiRequestId;
	}
	public void setRtiRequestId(String rtiRequestId) {
		this.rtiRequestId = rtiRequestId;
	}
	public String getOffcontact() {
		return offcontact;
	}
	public void setOffcontact(String offcontact) {
		this.offcontact = offcontact;
	}
	public String getResponseText() {
		return responseText;
	}
	public void setResponseText(String responseText) {
		this.responseText = responseText;
	}
	public String getResponseDate() {
		return responseDate;
	}
	public void setResponseDate(String responseDate) {
		this.responseDate = responseDate;
	}
	@Override
	public String toString() {
		return "responses [resId=" + resId + ", rtiRequestId=" + rtiRequestId + ", offcontact=" + offcontact
				+ ", responseText=" + responseText + ", responseDate=" + responseDate + "]";
	}
	
	
	

}
