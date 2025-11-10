package com.example.controller;

import java.lang.ProcessBuilder.Redirect;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.entities.Employee;
import com.example.service.EmployeeService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admin")
public class EmployeeController
{
	@Autowired
	EmployeeService employeeService;
	
	@GetMapping("/employee-management")
	public String employeeManagement(Model model, @RequestParam(name="page" , defaultValue = "0")int page,
			@RequestParam(name="size" , defaultValue = "5") int size, HttpSession session, RedirectAttributes attributes)
	{
		if(session.getAttribute("admin")== null)
		{
			attributes.addFlashAttribute("error", "Login first to Accsess");
			return"redirect:/admin/login";
		}
		Pageable pageable = PageRequest.of(page, size);
		Page<Employee> employees = employeeService.getEmployeesByPagination(pageable);
		
		model.addAttribute("employees", employees);
		return "admin/pages/employee-management"; 
	}
	@GetMapping("/addEmployee")
	public String addEmployeeForm(Model model, HttpSession session, RedirectAttributes attributes)
	{
		if(session.getAttribute("admin")== null)
		{
			attributes.addFlashAttribute("error", "Login first to Accsess");
			return"redirect:/admin/login";
		}
		model.addAttribute("employee", new Employee());
		return "/admin/pages/addEmployee";
	}
	@PostMapping("/addEmployee")
	public ModelAndView addEmployee(@ModelAttribute("employee") Employee employee,RedirectAttributes attributes, HttpSession session)
	{
		ModelAndView mv=new ModelAndView();
		if(session.getAttribute("admin")== null)
		{
			attributes.addFlashAttribute("error", "Login first to Accsess");
			mv.setViewName("redirect:/admin/login");
		}
		
		try 
		{
			employeeService.addEmployee(employee);
			attributes.addFlashAttribute("success", "Employee added successfully...");
		} catch (Exception e) 
		{
			attributes.addFlashAttribute("error", "Employee already exist");
		}
		
		mv.setViewName("redirect:/admin/addEmployee");
		
		return mv;
		
	}
	@GetMapping("/editEmployee")
	public String editEmployeeForm(@RequestParam("email") String email ,Model model,RedirectAttributes attributes,HttpSession session)
	{
		if(session.getAttribute("admin")== null)
		{
			attributes.addFlashAttribute("error", "Login first to Accsess...!");
			return"redirect:/admin/login";
		}
		Employee employee = employeeService.getEmployeeByEmail(email);
		if(employee != null)
		{
			model.addAttribute("employee", employee);
			return "/admin/pages/editEmployee";
		}
		else
		{
			attributes.addFlashAttribute("error", "Nice try");
			return "redirect:/admin/employee-management";
		}
	}
	
	@PostMapping("/editEmployee")
	public String editEmployee(@ModelAttribute("employee") Employee employee, RedirectAttributes attributes, HttpSession session)
	{
		if(session.getAttribute("admin")== null)
		{
			attributes.addFlashAttribute("error", "Login first to Accsess...!");
			return"redirect:/admin/login";
		}
		try 
		{
			employeeService.editEmployee(employee);
			attributes.addFlashAttribute("success", "Employee Updated Successfulyy...");
			
		}
		catch (Exception e) 
		{
			attributes.addFlashAttribute("error", "Employee Updation Failed..."+e.getMessage());
		}
		return "redirect:/admin/editEmployee?email="+employee.getEmail();
		
	}
	@GetMapping("/deleteEmployee")
	public String deleteEmployee(@RequestParam("email") String email, RedirectAttributes attributes, HttpSession session)
	{
		if(session.getAttribute("admin")== null)
		{
			attributes.addFlashAttribute("error", "Login first to Accsess...!");
			return"redirect:/admin/login";
		}
		if(email != null && !email.equals(""))
		{
			Employee employee = employeeService.getEmployeeByEmail(email);
			if(employee!=null)
			{
				try 
				{
					employeeService.deleteEmployee(email);
					attributes.addFlashAttribute("success", "Employee deleted Successfulyy...");
				} 
				catch (Exception e)
				{
					attributes.addFlashAttribute("error", "Employee deletion Failed..."+e.getMessage());
				}
				
			}
		}
		return "redirect:/admin/employee-management";
	}
	
	
	
}
