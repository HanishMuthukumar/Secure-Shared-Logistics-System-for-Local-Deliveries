package com.sharedlogistics.bean;

import java.io.Serializable;

public class ShipmentBean implements Serializable {
    private static final long serialVersionUID = 1L;

    private String trackingNumber;
    private String sender;
    private String receiver;
    private String destination;
    private String status;
    private String estimatedDelivery;

    public ShipmentBean() {}

    public ShipmentBean(String trackingNumber, String sender, String receiver, String destination, String status, String estimatedDelivery) {
        this.trackingNumber = trackingNumber;
        this.sender = sender;
        this.receiver = receiver;
        this.destination = destination;
        this.status = status;
        this.estimatedDelivery = estimatedDelivery;
    }

    public String getTrackingNumber() { return trackingNumber; }
    public void setTrackingNumber(String trackingNumber) { this.trackingNumber = trackingNumber; }

    public String getSender() { return sender; }
    public void setSender(String sender) { this.sender = sender; }

    public String getReceiver() { return receiver; }
    public void setReceiver(String receiver) { this.receiver = receiver; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getEstimatedDelivery() { return estimatedDelivery; }
    public void setEstimatedDelivery(String estimatedDelivery) { this.estimatedDelivery = estimatedDelivery; }
}
