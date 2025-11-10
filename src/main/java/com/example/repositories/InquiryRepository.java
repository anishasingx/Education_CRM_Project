package com.example.repositories;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.entities.Inquiry;

public interface InquiryRepository extends JpaRepository<Inquiry, Long>
{
	List<Inquiry> findByPhoneno(String phoneno);
}
