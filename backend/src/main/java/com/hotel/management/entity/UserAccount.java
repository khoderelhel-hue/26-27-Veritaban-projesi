package com.hotel.management.entity;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

@Entity
@Table(name = "kullanici")
public class UserAccount {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Kullanici_ID")
    private Integer id;

    @Column(name = "Kullanici_adi", nullable = false, unique = true, length = 30)
    private String username;

    @Column(name = "Kullanici_sifre_hash", nullable = false, length = 255)
    private String passwordHash;

    @Column(name = "Kullanici_rol", nullable = false, length = 30)
    private String role;

    @Column(name = "Misafir_ID", unique = true)
    private Integer guestId;

    @Column(name = "Personel_ID", unique = true)
    private Integer employeeId;

    protected UserAccount() {
    }

    public UserAccount(
            String username,
            String passwordHash,
            String role,
            Integer guestId,
            Integer employeeId) {
        this.username = username;
        this.passwordHash = passwordHash;
        this.role = role;
        this.guestId = guestId;
        this.employeeId = employeeId;
    }

    public void linkGuest(Integer guestId) {
        this.guestId = guestId;
    }

    public Integer getId() {
        return id;
    }

    public String getUsername() {
        return username;
    }

    @JsonIgnore
    public String getPasswordHash() {
        return passwordHash;
    }

    public String getRole() {
        return role;
    }

    public Integer getGuestId() {
        return guestId;
    }

    public Integer getEmployeeId() {
        return employeeId;
    }

}