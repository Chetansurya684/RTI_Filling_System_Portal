package com.r3sys.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;

import org.springframework.stereotype.Component;

@Entity
@Component
public class rti_requests {
	public rti_requests() {
		super();
		// TODO Auto-generated constructor stub
	}
	public rti_requests(int rtiRequestId, String citicontact, String rtiDepartment, String rtiSubject, String rtiDesc,
			String rtidate) {
		super();
		this.rtiRequestId = rtiRequestId;
		this.citicontact = citicontact;
		this.rtiDepartment = rtiDepartment;
		this.rtiSubject = rtiSubject;
		this.rtiDesc = rtiDesc;
		this.rtidate = rtidate;
	}
	@Id
	@GeneratedValue(strategy = GenerationType.AUTO)
	private int rtiRequestId;
	private String citicontact;
	private String rtiDepartment;
	private String rtiSubject;
	private String rtiDesc;
	private String rtidate;
	public int getRtiRequestId() {
		return rtiRequestId;
	}
	public void setRtiRequestId(int rtiRequestId) {
		this.rtiRequestId = rtiRequestId;
	}
	public String getCiticontact() {
		return citicontact;
	}
	public void setCiticontact(String citicontact) {
		this.citicontact = citicontact;
	}
	public String getRtiDepartment() {
		return rtiDepartment;
	}
	public void setRtiDepartment(String rtiDepartment) {
		this.rtiDepartment = rtiDepartment;
	}
	public String getRtiSubject() {
		return rtiSubject;
	}
	public void setRtiSubject(String rtiSubject) {
		this.rtiSubject = rtiSubject;
	}
	public String getRtiDesc() {
		return rtiDesc;
	}
	public void setRtiDesc(String rtiDesc) {
		this.rtiDesc = rtiDesc;
	}
	public String getRtidate() {
		return rtidate;
	}
	public void setRtidate(String rtidate) {
		this.rtidate = rtidate;
	}
	@Override
	public String toString() {
		return "rti_requests [rtiRequestId=" + rtiRequestId + ", citicontact=" + citicontact + ", rtiDepartment="
				+ rtiDepartment + ", rtiSubject=" + rtiSubject + ", rtiDesc=" + rtiDesc + ", rtidate=" + rtidate + "]";
	}
	
	

}
