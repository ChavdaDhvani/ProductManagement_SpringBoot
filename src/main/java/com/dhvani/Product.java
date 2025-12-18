package com.dhvani;


import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import lombok.Data;

@Entity
public class Product 
{
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;
	private String name;
	private String owner;
	private String type;
	private String place;
	private int warranty;
	
	
	public Product() {}


	public Product(String name, String owner, String type, String place, int warranty) {
		super();
		this.name = name;
		this.owner = owner;
		this.type = type;
		this.place = place;
		this.warranty = warranty;
	}


	public int getId() {
		return id;
	}


	public void setId(int id) {
		this.id = id;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getOwner() {
		return owner;
	}


	public void setOwner(String owner) {
		this.owner = owner;
	}


	public String getType() {
		return type;
	}


	public void setType(String type) {
		this.type = type;
	}


	public String getPlace() {
		return place;
	}


	public void setPlace(String place) {
		this.place = place;
	}


	public int getWarranty() {
		return warranty;
	}


	public void setWarranty(int warranty) {
		this.warranty = warranty;
	}


	@Override
	public String toString() {
		return "Product [id=" + id + ", name=" + name + ", owner=" + owner + ", type=" + type + ", place=" + place
				+ ", warranty=" + warranty + "]";
	}

	

	
	
	
	
	

}
