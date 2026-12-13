package com.hotel.management.entity;


import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import java.math.BigDecimal;

@Entity
@Table(name = "oda_tipi")
public class RoomType {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Oda_tipi_ID")
    private Integer id;

    @Column(name = "Oda_tipi_tip_ad")
    private String name;

    @Column(name = "Oda_tipi_kapasite")
    private Integer capacity;

    @Column(name = "Oda_tipi_aciklama")
    private String description;

    @Column(name = "Oda_tipi_temel_fiyat")
    private BigDecimal basePrice;


    protected RoomType() {

    }

    public Integer getId() { return id; }

    public String getName() { return name; }

    public Integer getCapacity() { return capacity; }

    public String getDescription() { return description; }

    public BigDecimal getBasePrice() { return basePrice; }


}
