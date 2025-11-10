package com.example.entities;

import java.util.Date;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table
public class Inquiry 
{
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;
	
	@Column(nullable = false)
	private Date inquiryDate;
	
	@Column(nullable = false)
	private String phoneno;
	
	@Column(nullable = false)
	private String CustomerName;
	
	@Column(nullable = false)
	private String intrestedCourse;
	
	@Column(nullable = false)
	private String discussion;
	
	@Column(nullable = false)
	private String inqueryType;

	@Column(nullable = false)
	private String callType;
	
	@Column(nullable = false)
	private String status;
	
	@Column(nullable = false)
	private String employeeEmail;
	


	public Long getId() {
		return id;
	}
	
	

	public Date getInquiryDate() {
		return inquiryDate;
	}



	public void setInquiryDate(Date inquiryDate) {
		this.inquiryDate = inquiryDate;
	}



	public void setId(Long id) {
		this.id = id;
	}

	public String getPhoneno() {
		return phoneno;
	}

	public void setPhoneno(String phoneno) {
		this.phoneno = phoneno;
	}

	public String getCustomerName() {
		return CustomerName;
	}

	public void setCustomerName(String customerName) {
		CustomerName = customerName;
	}

	public String getIntrestedCourse() {
		return intrestedCourse;
	}

	public void setIntrestedCourse(String intrestedCourse) {
		this.intrestedCourse = intrestedCourse;
	}

	public String getDiscussion() {
		return discussion;
	}

	public void setDiscussion(String discussion) {
		this.discussion = discussion;
	}

	public String getInqueryType() {
		return inqueryType;
	}

	public void setInqueryType(String inqueryType) {
		this.inqueryType = inqueryType;
	}

	public String getCallType() {
		return callType;
	}

	public void setCallType(String callType) {
		this.callType = callType;
	}

	

	public String getStatus() {
		return status;
	}



	public void setStatus(String status) {
		this.status = status;
	}



	public String getEmployeeEmail() {
		return employeeEmail;
	}

	public void setEmployeeEmail(String employeeEmail) {
		this.employeeEmail = employeeEmail;
	}
	
	
	
}
