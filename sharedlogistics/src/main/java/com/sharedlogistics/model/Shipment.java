package com.sharedlogistics.model;

import java.io.Serializable;
import java.sql.Timestamp;

public class Shipment implements Serializable {
    private static final long serialVersionUID = 1L;

    private int id;
    private String trackingId;
    private String senderName;
    private String receiverName;
    private String pickupAddress;
    private String destination;
    private double weight;
    private String status;
    private Timestamp createdAt;

    public Shipment() {}

    public Shipment(int id, String trackingId, String senderName, String receiverName, String pickupAddress, String destination, double weight, String status, Timestamp createdAt) {
        this.id = id;
        this.trackingId = trackingId;
        this.senderName = senderName;
        this.receiverName = receiverName;
        this.pickupAddress = pickupAddress;
        this.destination = destination;
        this.weight = weight;
        this.status = status;
        this.createdAt = createdAt;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTrackingId() { return trackingId; }
    public void setTrackingId(String trackingId) { this.trackingId = trackingId; }

    public String getSenderName() { return senderName; }
    public void setSenderName(String senderName) { this.senderName = senderName; }

    public String getReceiverName() { return receiverName; }
    public void setReceiverName(String receiverName) { this.receiverName = receiverName; }

    public String getPickupAddress() { return pickupAddress; }
    public void setPickupAddress(String pickupAddress) { this.pickupAddress = pickupAddress; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    public double getWeight() { return weight; }
    public void setWeight(double weight) { this.weight = weight; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
