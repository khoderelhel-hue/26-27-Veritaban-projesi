package com.hotel.management.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import java.time.LocalDate;

@Entity
@Table(name = "misafir")
public class Guest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Misafir_ID")
    private Integer id;

    @Column(name = "Misafir_ad", nullable = false, length = 50)
    private String firstName;

    @Column(name = "Misafir_soyad", nullable = false, length = 50)
    private String lastName;

    @Column(name = "Misafir_tc_pasaport_no", nullable = false, unique = true, length = 20)
    private String identityNumber;

    @Column(name = "Misafir_telefon", nullable = false, length = 20)
    private String phone;

    @Column(name = "Misafir_eposta", nullable = false, length = 150)
    private String email;

    @Column(name = "Misafir_dogum_tarihi", nullable = false)
    private LocalDate birthDate;

    protected Guest(){
    }

    public Guest(
            String firstName,
            String lastName,
            String identityNumber,
            String phone,
            String email,
            LocalDate birthDate
    ){
        this.firstName = firstName;
        this.lastName = lastName;
        this.identityNumber = identityNumber;
        this.phone = phone;
        this.email = email;
        this.birthDate = birthDate;
    }

    public void updateGuestDetails(
            String firstName,
            String lastName,
            String identityNumber,
            String phone,
            String email,
            LocalDate birthDate){
        this.firstName = firstName;
        this.lastName = lastName;
        this.identityNumber = identityNumber;
        this.phone = phone;
        this.email = email;
        this.birthDate = birthDate;
    }

    public Integer getId() { return id; }

    public String getFirstName() { return firstName; }

    public String getLastName() { return lastName; }

    public String getIdentityNumber() { return identityNumber; }

    public String getPhone() { return phone; }

    public String getEmail() { return email; }

    public LocalDate getBirthDate() { return birthDate; }

}