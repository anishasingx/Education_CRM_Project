package com.example.controller;

import java.util.Date;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.entities.Employee;
import com.example.entities.FollowUps;
import com.example.entities.Inquiry;
import com.example.service.CourseService;
import com.example.service.FollowUpService;
import com.example.service.InquiryService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/employee")
public class InquiryController
{
	@Autowired
	CourseService courseService;
	
	@Autowired
	InquiryService inquiryService;
	
	@Autowired
	FollowUpService followUpService;
	
	
	@GetMapping("/inquiry")
	public String inquiryPage(Model model, HttpSession session)
	{
		Employee employee = (Employee) session.getAttribute("employee");
		if(employee!=null)
		{
			model.addAttribute("CourseNames", courseService.getCourseNames());
			model.addAttribute("employee", employee);
			model.addAttribute("inquiry", new Inquiry());
			return "/employee/inquiry";
		}
		else
		{
			return "redirect:/employee/login";
		}
	}
	
	@GetMapping("/newInquiry")
	public String newInquiryPage(Model model, HttpSession session)
	{
		Employee employee = (Employee) session.getAttribute("employee");
		if(employee!=null)
		{
			model.addAttribute("CourseNames", courseService.getCourseNames());
			model.addAttribute("inquiry", new Inquiry());
			model.addAttribute("employee", employee);
			return "/employee/newInquiry";
		}
		else
		{
			return "redirect:/employee/login";
		}
	}
	
	@PostMapping("/addInquiry")
	public String addInquiry(@ModelAttribute("inquiry") Inquiry inquiry, 
			@RequestParam(name="followUpDate", required= false) String followUpDate, Model model,
			HttpSession session,RedirectAttributes attributes)
	{
		Employee employee = (Employee) session.getAttribute("employee");
		inquiry.setEmployeeEmail(employee.getEmail());
		inquiry.setInquiryDate(new Date());
		try
		{
			inquiryService .addInquiry(inquiry);
			if(inquiry.getStatus().equals("Intrested-(Follow Up)") && followUpDate != null)
			{
				FollowUps followUp = new FollowUps();
				followUp.setFollowUpDate(followUpDate);
				followUp.setEmployeeEmail(employee.getEmail());
				followUp.setPhoneno(inquiry.getPhoneno());
				followUpService.addFollowUps(followUp);
			}
			attributes.addFlashAttribute("success", "Inquiry Added Successfully...");
		} 
		catch (Exception e)
		{
			attributes.addFlashAttribute("error", "Failed to add query..."+e.getMessage());
		}
		return "redirect:/employee/newInquiry";
		
	}
	
	@PostMapping("continueInquiry")
	public String continueInquiry(@ModelAttribute("inquiry") Inquiry inquiry, 
			@RequestParam(name="followUpDate", required= false) String followUpDate, Model model,
			HttpSession session,RedirectAttributes attributes)
	{
		Employee employee = (Employee) session.getAttribute("employee");
		inquiry.setEmployeeEmail(employee.getEmail());
		inquiry.setInquiryDate(new Date());
		try
		{
			inquiryService .addInquiry(inquiry);
			if(inquiry.getStatus().equals("Intrested-(Follow Up)") && followUpDate != null)
			{
				FollowUps followUp = new FollowUps();
				followUp.setFollowUpDate(followUpDate);
				followUp.setEmployeeEmail(employee.getEmail());
				followUp.setPhoneno(inquiry.getPhoneno());
				followUpService.addFollowUps(followUp);
			}
			else
			{
				followUpService.deleteFollowUp(inquiry.getPhoneno());
			}
			attributes.addFlashAttribute("success", "Inquiry Added Successfully...");
		} 
		catch (Exception e)
		{
			attributes.addFlashAttribute("error", "Failed to add query..."+e.getMessage());
		}
		return "redirect:/employee/inquiry";
		
	}
}
