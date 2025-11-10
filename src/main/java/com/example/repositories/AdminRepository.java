package com.example.repositories;

import org.springframework.data.jpa.repository.JpaRepository;

import com.example.entities.Admin;
import java.util.List;


public interface AdminRepository extends JpaRepository<Admin, Long>
{
	Admin findByEmail(String email);
}
