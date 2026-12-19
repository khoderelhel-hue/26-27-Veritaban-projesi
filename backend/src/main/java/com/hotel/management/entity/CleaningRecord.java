package com.hotel.management.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "temizlik_kaydi")
public class CleaningRecord {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Temizlik_kayit_ID")
    private Integer id;

    @Column(name = "Temizlik_kayit_tarih", nullable = false)
    private LocalDate cleaningDate;

    @Column(name = "Temizlik_kayit_durum", nullable = false)
    private String status;

    @Column(name = "Oda_ID", nullable = false)
    private Integer roomId;

    @Column(name = "Personel_ID", nullable = false)
    private Integer employeeId;

    protected CleaningRecord() {
    }

    public CleaningRecord(
            LocalDate cleaningDate,
            Integer roomId,
            Integer employeeId) {
        this.cleaningDate = cleaningDate;
        this.status = "Beklemede";
        this.roomId = roomId;
        this.employeeId = employeeId;
    }

    public Integer getId() {
        return id;
    }

    public LocalDate getCleaningDate() {
        return cleaningDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Integer getRoomId() {
        return roomId;
    }

    public Integer getEmployeeId() {
        return employeeId;
    }


}