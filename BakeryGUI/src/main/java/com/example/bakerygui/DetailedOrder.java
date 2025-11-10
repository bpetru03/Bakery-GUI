package com.example.bakerygui;

public class DetailedOrder {
    private String prodName;
    private int prodQuantity;

    DetailedOrder(int prodQuantity, String prodName){
        this.prodQuantity = prodQuantity;
        this.prodName = prodName;
    }

    public int getProdQuantity(){
        return prodQuantity;
    }

    public String getProdName(){
        return prodName;
    }
}
