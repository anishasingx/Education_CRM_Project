package com.example.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.example.entities.Inquiry;
import com.example.repositories.InquiryRepository;

@Service
public class InquiryService 
{
	@Autowired
	InquiryRepository repository;
	
	public void addInquiry(Inquiry inquiry)
	{
		try {
			repository.save(inquiry);
		} catch (Exception e)
		{
			throw new RuntimeException("An error occured...");
		}
	}
	
	public List<Inquiry> findByNumber(String number)
	{
		return repository.findByPhoneno(number);
	}
}
