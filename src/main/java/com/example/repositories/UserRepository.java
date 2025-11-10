package com.example.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.entities.User;
import java.util.List;


@Repository
public interface UserRepository extends JpaRepository<User, Long>
{
	User findByEmail(String email);
	User findByPhoneno(String phoneno);
	User findById(long id);
}
