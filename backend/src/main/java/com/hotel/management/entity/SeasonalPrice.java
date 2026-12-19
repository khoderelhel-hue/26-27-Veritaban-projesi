package com.hotel.management.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "sezon_fiyati")
public class SeasonalPrice {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Sezon_fiyati_ID")
    private Integer id;

    @Column(name = "Sezon_fiyati_baslangic_tarihi", nullable = false)
    private LocalDate startDate;

    @Column(name = "Sezon_fiyati_bitis_tarihi", nullable = false)
    private LocalDate endDate;

    @Column(name = "Sezon_fiyati_gecelik_fiyat",
            nullable = false, precision = 10, scale = 2)
    private BigDecimal nightlyRate;

    @Column(name = "Oda_tipi_ID", nullable = false)
    private Integer roomTypeId;

    protected SeasonalPrice() {
    }

    public SeasonalPrice(
            LocalDate startDate,
            LocalDate endDate,
            BigDecimal nightlyRate,
            Integer roomTypeId) {
        this.startDate = startDate;
        this.endDate = endDate;
        this.nightlyRate = nightlyRate;
        this.roomTypeId = roomTypeId;
    }

    public Integer getId() {
        return id;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public LocalDate getEndDate() {
        return endDate;
    }

    public BigDecimal getNightlyRate() {
        return nightlyRate;
    }

    public Integer getRoomTypeId() {
        return roomTypeId;
    }
}