package com.example.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.example.entities.Orders;

public interface SalesRepository extends JpaRepository<Orders, Long>
{
	@Query(value = "select sum(course_price) from orders", nativeQuery = true)
	String findTotalSales();
	
	
	@Query(value = "select sum(course_price) as employeeSaleTotal from orders where employee_email <> 'null' ",nativeQuery = true)
	String findTotalEmployeeSalesAmount();
	
	
	@Query(value = "select e.name, e.email, e.phoneno, sum(o.course_price) from employee e join orders o on e.email=o.employee_email group by e.name, e.email,e.phoneno", nativeQuery = true)
	List<Object[]> findEachEmployeeWithTotalSales();
}
