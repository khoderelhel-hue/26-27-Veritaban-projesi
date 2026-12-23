package com.hotel.management.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import java.time.LocalDate;

@Entity
@Table(name = "Rezervasyon")
public class Reservation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Rezervasyon_ID")
    private Integer id;

    @Column(name = "Rezervasyon_kisi_sayisi", nullable = false)
    private Integer guestCount;

    @Column(name = "Rezervasyon_durum", nullable = false)
    private String status;

    @Column(name = "Rezervasyon_olusturma_tarihi", nullable = false)
    private LocalDate createdAt;

    @Column(name = "Rezervasyon_planlanan_giris_tarihi", nullable = false)
    private LocalDate plannedCheckInDate;

    @Column(name = "Rezervasyon_planlanan_cikis_tarihi", nullable = false)
    private LocalDate plannedCheckOutDate;

    @Column(name = "Misafir_ID", nullable = false)
    private Integer guestId;

    @Column(name = "Oda_ID", nullable = false)
    private Integer roomId;

    protected Reservation() {

    }

    public Reservation(
            Integer guestCount,
            String status,
            LocalDate plannedCheckInDate,
            LocalDate plannedCheckOutDate,
            Integer guestId,
            Integer roomId) {
        this.guestCount = guestCount;
        this.status = status;
        this.createdAt = LocalDate.now();
        this.plannedCheckInDate = plannedCheckInDate;
        this.plannedCheckOutDate = plannedCheckOutDate;
        this.guestId = guestId;
        this.roomId = roomId;
    }

    public Integer getId() {
        return id;
    }

    public Integer getGuestCount() {
        return guestCount;
    }

    public String getStatus() {
        return status;
    }

    public LocalDate getCreatedAt() {
        return createdAt;
    }

    public LocalDate getPlannedCheckInDate() {
        return plannedCheckInDate;
    }

    public LocalDate getPlannedCheckOutDate() {
        return plannedCheckOutDate;
    }

    public Integer getGuestId() {
        return guestId;
    }

    public Integer getRoomId() {
        return roomId;
    }



    public void cancel(){
        this.status = "Iptal";
    }

    public void confirm(){
        this.status = "Onaylandi";
    }

    public void complete() {this.status = "tamamlandi";}

    public void updateReservationDetails(
            Integer guestCount,
            LocalDate plannedCheckInDate,
            LocalDate plannedCheckOutDate,
            Integer guestId,
            Integer roomId) {

        this.guestCount = guestCount;
        this.plannedCheckInDate = plannedCheckInDate;
        this.plannedCheckOutDate = plannedCheckOutDate;
        this.guestId = guestId;
        this.roomId = roomId;
    }

}