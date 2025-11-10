package com.example.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import com.example.controller.AdminController;
import com.example.entities.Employee;
import com.example.repositories.EmployeeRepository;

@Service
public class EmployeeService
{

	
    private final AdminController adminController;
	@Autowired
	EmployeeRepository repository;

    EmployeeService(AdminController adminController) {
        this.adminController = adminController;
    }
	
	public Page<Employee> getEmployeesByPagination(Pageable pageable)
	{
		return repository.findAll(pageable);
		
	}
	public void addEmployee(Employee employee)
	{
		Employee emp = repository.findByEmail(employee.getEmail());
		if(emp==null)
		{
			repository.save(employee);	
		}
		else
		{
			throw new RuntimeException("Employee already exist");
		}
	}
	public Employee getEmployeeByEmail(String email)
	{
		return repository.findByEmail(email);
	}
	public Employee getEmployeeByPhoneno(String phoneno)
	{
		return repository.findByPhoneno(phoneno);
	}
	public void editEmployee(Employee employee)
	{
		try
		{
			repository.save(employee) ;
		} 
		catch (Exception e)
		{
			throw new RuntimeException("Some error "+e.getMessage());
		}
	}
	public void deleteEmployee(String email)
	{
		Employee employee = repository.findByEmail(email);
		if(employee != null)
		{
			repository.delete(employee);
		}
		else
		{
			throw new RuntimeException("error employee not found");
		}
	}

	public Employee validateEmployee(String email, String password) 
	{
		Employee employee = repository.findByEmail(email);
		if(employee != null)
		{
			if(employee.getPassword().equals(password))
			{
				return employee;
			}
		}
		return null;
			
	}
}
