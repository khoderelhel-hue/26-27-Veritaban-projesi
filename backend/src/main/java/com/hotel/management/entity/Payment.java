package com.hotel.management.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;

@Entity
@Table(name = "odeme")
public class Payment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Odeme_ID")
    private Integer id;

    @Column(name = "Odeme_tutar", nullable = false, precision = 10, scale = 2)
    private BigDecimal amount;

    @Column(name = "Odeme_odeme_turu", nullable = false, length = 30)
    private String paymentMethod;

    @Column(name = "Odeme_tarihi", nullable = false)
    private LocalDate paymentDate;

    @Column(name = "Konaklama_ID", nullable = false, unique = true)
    private Integer stayId;

    protected Payment() {
    }

    public Payment(
            BigDecimal amount,
            String paymentMethod,
            LocalDate paymentDate,
            Integer stayId) {
        this.amount = amount;
        this.paymentMethod = paymentMethod;
        this.paymentDate = paymentDate;
        this.stayId = stayId;
    }

    public Integer getId() {
        return id;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public LocalDate getPaymentDate() {
        return paymentDate;
    }

    public Integer getStayId() {
        return stayId;
    }
}