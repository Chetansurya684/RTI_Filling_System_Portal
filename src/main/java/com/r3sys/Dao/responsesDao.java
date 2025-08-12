package com.r3sys.Dao;

import java.util.List;

import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.r3sys.model.responses;

@Component
public class responsesDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	// insert
	@Transactional
	public int addresponses(responses responses){
		Integer i = (Integer)hibernateTemplate.save(responses);
		return i;
	}
	
	//select one
	public responses getresponses(int resId){
		responses responses = hibernateTemplate.get(responses.class, resId);
		return responses;
	}
	
	//select All
	public List<responses> getAllresponses(){
		List<responses> responses = hibernateTemplate.loadAll(responses.class);
		return responses;
	}
	
	//delete
	@Transactional
	public void deleteresponses(int resId){
		responses responses = hibernateTemplate.get(responses.class, resId);
		hibernateTemplate.delete(responses);
	}
	
	//update
	@Transactional
	public void updateresponses(responses responses){
		hibernateTemplate.update(responses);
	}
	
	public HibernateTemplate getHibernateTemplate(){
		return hibernateTemplate;
	}
	
	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}
}
