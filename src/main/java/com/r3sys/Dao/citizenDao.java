package com.r3sys.Dao;
import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.r3sys.model.citizen;


@Component
public class citizenDao {
	
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	// insert
	@Transactional
	public int addcitizen(citizen citizen){
		Integer i = (Integer)hibernateTemplate.save(citizen);
		return i;
	}
	
	//select one
	public citizen getcitizen(int citiId){
		citizen citizen = hibernateTemplate.get(citizen.class, citiId);
		return citizen;
	}
	
	//select All
	public List<citizen> getAllcitizen(){
		List<citizen> citizen = hibernateTemplate.loadAll(citizen.class);
		return citizen;
	}
	
	//delete
	@Transactional
	public void deletecitizen(int citiId){
		citizen citizen = hibernateTemplate.get(citizen.class, citiId);
		hibernateTemplate.delete(citizen);
	}
	
	//update
	@Transactional
	public void updatecitizen(citizen citizen){
		hibernateTemplate.update(citizen);
	}
	
	public HibernateTemplate getHibernateTemplate(){
		return hibernateTemplate;
	}
	
	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}

	public String insertData(String string) 
	{
		// TODO Auto-generated method stub
		return null;
	}
}