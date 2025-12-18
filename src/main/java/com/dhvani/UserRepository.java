package com.dhvani;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<WebUser, Integer> 
{
	Optional<WebUser> findByEmail(String email);

}
