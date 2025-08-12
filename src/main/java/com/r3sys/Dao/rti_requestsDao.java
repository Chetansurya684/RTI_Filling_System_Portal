package com.r3sys.Dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.r3sys.model.rti_requests;

@Component
public class rti_requestsDao 
{
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	// insert
	@Transactional
	public int addrti_requests(rti_requests rti_requests){
		Integer i = (Integer)hibernateTemplate.save(rti_requests);
		return i;
	}
	
	//select one
	public rti_requests getrti_requests(int rtiId){
		rti_requests rti_requests = hibernateTemplate.get(rti_requests.class, rtiId);
		return rti_requests;
	}
	
	//select All
	public List<rti_requests> getAllrti_requests(){
		List<rti_requests> rti_requests = hibernateTemplate.loadAll(rti_requests.class);
		return rti_requests;
	}
	
	//delete
	@Transactional
	public void deleterti_requests(int rtiId){
		rti_requests rti_requests = hibernateTemplate.get(rti_requests.class, rtiId);
		hibernateTemplate.delete(rti_requests);
	}
	
	//update
	@Transactional
	public void updaterti_requests(rti_requests rti_requests){
		hibernateTemplate.update(rti_requests);
	}
	
	public HibernateTemplate getHibernateTemplate(){
		return hibernateTemplate;
	}
	
	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
}