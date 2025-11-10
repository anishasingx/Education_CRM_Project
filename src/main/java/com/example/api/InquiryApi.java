package com.example.api;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.example.entities.Inquiry;
import com.example.service.InquiryService;

import jakarta.servlet.http.HttpSession;

@RestController
@RequestMapping("/employee/api")
public class InquiryApi
{
	
	@Autowired
	InquiryService inquiryService;
	
	
	@GetMapping("/searchByPhoneNo")
	public List<Inquiry> searchInquiries(@RequestParam("phoneno") String phoneno, HttpSession session)
	{
		System.out.println(inquiryService.findByNumber(phoneno));
		if(session.getAttribute("employee") != null)
		{
			return inquiryService.findByNumber(phoneno);
			
			
		}
		return null;
	}
}
