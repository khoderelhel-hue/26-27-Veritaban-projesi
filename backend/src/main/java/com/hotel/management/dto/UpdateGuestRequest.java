package com.hotel.management.dto;



import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import jakarta.validation.constraints.PastOrPresent;

import java.time.LocalDate;

public class UpdateGuestRequest{

    @NotBlank(message = "First name cannot be blank")
    @Size(max = 50, message = "First name cannot exceed 50 characters")
    private String firstName;

    @NotBlank(message = "Last name cannot be blank")
    @Size(max = 50, message = "Last name cannot exceed 50 characters")
    private String lastName;

    @NotBlank(message = "Identity number cannot be blank")
    @Size(max = 20, message = "Identity number cannot exceed 20 characters")
    private String identityNumber;

    @NotBlank(message = "Phone cannot be blank")
    @Size(max = 20, message = "Phone cannot exceed 20 characters")
    private String phone;

    @NotBlank(message = "Email cannot be blank")
    @Size(max = 150, message = "Email cannot exceed 150 characters")
    private String email;

    @PastOrPresent(message = "Birth date cannot be in the future")
    @NotNull(message = "Birth date is required")
    private LocalDate birthDate;



    public String getFirstName() { return firstName; }

    public String getLastName() { return lastName; }

    public String getIdentityNumber() { return identityNumber; }

    public String getPhone() { return phone; }

    public String getEmail() { return email; }

    public LocalDate getBirthDate() { return birthDate; }




    public void setFirstName(String firstName) { this.firstName = firstName; }

    public void setLastName(String lastName) { this.lastName = lastName; }

    public void setIdentityNumber(String identityNumber) { this.identityNumber = identityNumber; }

    public void setPhone(String phone) { this.phone = phone; }

    public void setEmail(String email) { this.email = email; }

    public void setBirthDate(LocalDate birthDate) { this.birthDate = birthDate; }


}