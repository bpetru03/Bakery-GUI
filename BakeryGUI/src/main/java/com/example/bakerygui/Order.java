package com.example.bakerygui;

public class Order {
    private String customer;
    private String employee;
    private String orderDate;
    private int orderId;
    private double orderValue;

    Order(String customer, String employee, String orderDate, int orderId, double orderValue){
        this.customer = customer;
        this.employee = employee;
        this.orderDate = orderDate;
        this.orderId = orderId;
        this.orderValue = orderValue;
    }

    public String getCustomer(){
        return customer;
    }

    public String getEmployee(){
        return employee;
    }

    public String getOrderDate(){
        return orderDate;
    }

    public int getOrderId(){
        return orderId;
    }

    public double getOrderValue(){
        return orderValue;
    }
}
