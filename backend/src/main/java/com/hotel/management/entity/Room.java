package com.hotel.management.entity;


import com.hotel.management.dto.UpdateRoomRequest;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;


@Entity
@Table(name = "Oda")
public class Room {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Oda_ID")
    private Integer id;

    @Column(name = "Oda_oda_numarasi", nullable = false, unique = true, length = 4)
    private String roomNumber;

    @Column(name = "Oda_kat", nullable = false)
    private Integer floor;

    @Column(name = "Oda_durum", nullable = false)
    private String status;

    @Column(name = "Oda_tipi_ID", nullable = false)
    private Integer roomTypeId;


    protected Room(){

    }

    public Room(String roomNumber, Integer floor, String status, Integer roomTypeId) {
        this.roomNumber = roomNumber;
        this.floor = floor;
        this.status = status;
        this.roomTypeId = roomTypeId;
    }

    public void updateRoomDetails(
            String roomNumber,
            Integer floor,
            String status,
            Integer roomTypeId) {

        this.roomNumber = roomNumber;
        this.floor = floor;
        this.status = status;
        this.roomTypeId = roomTypeId;
    }



    public Integer getId() { return id; }

    public String getRoomNumber() {
        return roomNumber;
    }

    public Integer getFloor() {
        return floor;
    }

    public String getStatus() { return status; }

    public Integer getRoomTypeId() {
        return roomTypeId;
    }


    public void markOccupied() {
        this.status = "Dolu";
    }

    public void markNeedsCleaning() {
        this.status = "Temizlikte";
    }

}