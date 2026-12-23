package com.hotel.management.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "personel")
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Personel_ID")
    private Integer id;

    @Column(name = "Personel_ad", nullable = false, length = 30)
    private String firstName;

    @Column(name = "Personel_soyad", nullable = false, length = 30)
    private String lastName;

    @Column(name = "Personel_gorev", nullable = false, length = 30)
    private String jobTitle;

    @Column(name = "Personel_ise_giris_tarihi", nullable = false)
    private LocalDate hireDate;

    protected Employee(){

    }

    public Employee(
            String firstName,
            String lastName,
            String jobTitle,
            LocalDate hireDate) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.jobTitle = jobTitle;
        this.hireDate = hireDate;
    }

    public Integer getId() {
        return id;
    }

    public String getFirstName() {
        return firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public String getJobTitle() {
        return jobTitle;
    }

    public LocalDate getHireDate() {
        return hireDate;
    }


}