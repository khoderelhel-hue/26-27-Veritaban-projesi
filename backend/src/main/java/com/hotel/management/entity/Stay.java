package com.hotel.management.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "konaklama")
public class Stay {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Konaklama_ID")
    private Integer id;

    @Column(name = "Konaklama_gercek_giris_zamani", nullable = false)
    private LocalDateTime actualCheckIn;

    @Column(name = "Konaklama_gercek_cikis_zamani")
    private LocalDateTime actualCheckOut;

    @Column(name = "Rezervasyon_ID", nullable = false, unique = true)
    private Integer reservationId;

    @Column(name = "checkin_Personel_ID", nullable = false)
    private Integer checkInEmployeeId;

    @Column(name = "checkout_Personel_ID")
    private Integer checkOutEmployeeId;



    protected Stay() {
    }

    public Stay(Integer reservationId, Integer checkInEmployeeId, LocalDateTime actualCheckIn){
        this.reservationId = reservationId;
        this.checkInEmployeeId = checkInEmployeeId;
        this.actualCheckIn = actualCheckIn;
    }



    public Integer getId() {
        return id;
    }

    public LocalDateTime getActualCheckIn() {
        return actualCheckIn;
    }

    public void setActualCheckIn(LocalDateTime actualCheckIn) {
        this.actualCheckIn = actualCheckIn;
    }

    public LocalDateTime getActualCheckOut() {
        return actualCheckOut;
    }

    public void setActualCheckOut(LocalDateTime actualCheckOut) {
        this.actualCheckOut = actualCheckOut;
    }

    public Integer getReservationId() {
        return reservationId;
    }

    public void setReservationId(Integer reservationId) {
        this.reservationId = reservationId;
    }

    public Integer getCheckInEmployeeId() {
        return checkInEmployeeId;
    }

    public void setCheckInEmployeeId(Integer checkInEmployeeId) {
        this.checkInEmployeeId = checkInEmployeeId;
    }

    public Integer getCheckOutEmployeeId() {
        return checkOutEmployeeId;
    }

    public void setCheckOutEmployeeId(Integer checkOutEmployeeId) {
        this.checkOutEmployeeId = checkOutEmployeeId;
    }

}