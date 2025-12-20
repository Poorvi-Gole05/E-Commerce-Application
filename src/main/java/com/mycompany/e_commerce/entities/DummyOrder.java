package com.mycompany.e_commerce.entities;

public class DummyOrder {
    private String orderId;
    private String item;
    private String date;
    private String status;
    private double total;

    public DummyOrder(String orderId, String item, String date, String status, double total) {
        this.orderId = orderId;
        this.item = item;
        this.date = date;
        this.status = status;
        this.total = total;
    }

    public String getOrderId() { return orderId; }
    public String getItem() { return item; }
    public String getDate() { return date; }
    public String getStatus() { return status; }
    public double getTotal() { return total; }
}
