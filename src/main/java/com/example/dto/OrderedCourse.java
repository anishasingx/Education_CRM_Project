package com.example.dto;

public class OrderedCourse 
{
	private String name;
	private String img_url;
	private String description;
	private String updated_on;
	private String date_of_purchase;
	private String course_price;
	private String order_id;
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getImg_url() {
		return img_url;
	}
	public void setImg_url(String img_url) {
		this.img_url = img_url;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public String getUpdated_on() {
		return updated_on;
	}
	public void setUpdated_on(String updated_on) {
		this.updated_on = updated_on;
	}
	public String getDate_of_purchase() {
		return date_of_purchase;
	}
	public void setDate_of_purchase(String date_of_purchase) {
		this.date_of_purchase = date_of_purchase;
	}
	public String getCourse_price() {
		return course_price;
	}
	public void setCourse_price(String course_price) {
		this.course_price = course_price;
	}
	public String getOrder_id() {
		return order_id;
	}
	public void setOrder_id(String order_id) {
		this.order_id = order_id;
	}
	@Override
	public String toString() {
		return "OrderedCourse [name=" + name + ", img_url=" + img_url + ", description=" + description + ", updated_on="
				+ updated_on + ", date_of_purchase=" + date_of_purchase + ", course_price=" + course_price
				+ ", order_id=" + order_id + "]";
	}
	
	
	

}
