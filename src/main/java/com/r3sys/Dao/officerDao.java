package com.r3sys.Dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.r3sys.model.officer;

@Component
public class officerDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	// insert
	@Transactional
	public int addofficer(officer offname){
		Integer i = (Integer)hibernateTemplate.save(offname);
		return i;
	}
	
	//select one
	public officer getofficer(int offId){
		officer officer = hibernateTemplate.get(officer.class, offId);
		return officer;
	}
	
	//select All
	public List<officer> getAllofficer(){
		List<officer> officer = hibernateTemplate.loadAll(officer.class);
		
		return officer;
	}
	
	//delete
	@Transactional
	public void deleteofficer(String offname){
		officer officer = hibernateTemplate.get(officer.class, offname);
		hibernateTemplate.delete(officer);
	}
	
	//update
	@Transactional
	public void updateofficer(officer officer){
		hibernateTemplate.update(officer);
	}
	
	public HibernateTemplate getHibernateTemplate(){
		return hibernateTemplate;
	}
	
	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
@Transactional
	public int deleteOfficerById(int offId) {
		// TODO Auto-generated method stub
		officer officer = hibernateTemplate.get(officer.class, offId);
		hibernateTemplate.delete(officer);
		return 0;
	}

	
}