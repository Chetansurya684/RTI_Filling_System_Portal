package com.r3sys.Dao;

import java.util.List;


import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.r3sys.model.Admin;

@Component
public class AdminDao {
	@Autowired
	private HibernateTemplate hibernateTemplate;
	
	// insert
	@Transactional
	public int addAdmin(Admin admin){
		Integer i = (Integer)hibernateTemplate.save(admin);
		return i;
	}
	
	//select one
	public Admin getCustomer(String email){
		Admin admin = hibernateTemplate.get(Admin.class, email);
		return admin;
	}
	
	//select All
	public List<Admin> getAllCustomers(){
		List<Admin> admin = hibernateTemplate.loadAll(Admin.class);
		return admin;
	}
	
	//delete
	@Transactional
	public void deleteAdmin(String password){
		Admin admin = hibernateTemplate.get(Admin.class, password);
		hibernateTemplate.delete(admin);
	}
	
	//update
	@Transactional
	public void updateAdmin(Admin admin){
		hibernateTemplate.update(admin);
	}
	
	public HibernateTemplate getHibernateTemplate(){
		return hibernateTemplate;
	}
	
	public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
		this.hibernateTemplate = hibernateTemplate;
	}

//	public Admin getAdminByUsernameAndPassword(String username, String password) {
//		// TODO Auto-generated method stub
//		return null;
//	}
//
//	public Admin getAdminByUsernameAndPassword(String email, String password) {
//		// TODO Auto-generated method stub
//		return null;
//	}
}