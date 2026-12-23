package com.hotel.management.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "ek_hizmet")
public class ExtraService {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Ek_hizmet_ID")
    private Integer id;

    @Column(name = "Ek_hizmet_ad", nullable = false, length = 30)
    private String name;

    @Column(name = "Ek_hizmet_birim_fiyat", nullable = false, precision = 10, scale = 2)
    private BigDecimal unitPrice;

    protected ExtraService(){
    }

    public ExtraService(String name, BigDecimal unitPrice){
        this.name = name;
        this.unitPrice = unitPrice;
    }

    public Integer getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public BigDecimal getUnitPrice() {
        return unitPrice;
    }
}