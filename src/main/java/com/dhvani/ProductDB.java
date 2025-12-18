package com.dhvani;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface ProductDB extends CrudRepository<Product, Integer>{

	Product findByName(String name);


}
