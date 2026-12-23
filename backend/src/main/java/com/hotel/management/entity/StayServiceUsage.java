package com.hotel.management.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "konaklama_hizmeti")
public class StayServiceUsage {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Konaklama_hizmeti_ID")
    private Integer id;

    @Column(name = "Konaklama_hizmeti_adet", nullable = false)
    private Integer quantity;

    @Column(name = "Konaklama_hizmeti_tarih", nullable = false)
    private LocalDate serviceDate;

    @Column(name = "Konaklama_ID", nullable = false)
    private Integer stayId;

    @Column(name = "Ek_hizmet_ID", nullable = false)
    private Integer extraServiceId;

    protected StayServiceUsage() {
    }

    public StayServiceUsage(
            Integer quantity,
            LocalDate serviceDate,
            Integer stayId,
            Integer extraServiceId) {
        this.quantity = quantity;
        this.serviceDate = serviceDate;
        this.stayId = stayId;
        this.extraServiceId = extraServiceId;
    }

    public Integer getId(){
        return id;
    }

    public Integer getQuantity(){
        return quantity;
    }

    public LocalDate getServiceDate(){
        return serviceDate;
    }

    public Integer getStayId() {
        return stayId;
    }

    public Integer getExtraServiceId(){
        return extraServiceId;
    }
}