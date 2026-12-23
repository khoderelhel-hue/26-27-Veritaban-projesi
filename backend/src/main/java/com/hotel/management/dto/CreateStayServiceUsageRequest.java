package com.hotel.management.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.PastOrPresent;
import jakarta.validation.constraints.Positive;

import java.time.LocalDate;

public class CreateStayServiceUsageRequest {

    @NotNull
    @Positive
    private Integer quantity;

    @NotNull
    @PastOrPresent
    private LocalDate serviceDate;

    @NotNull
    @Positive
    private Integer extraServiceId;

    public Integer getQuantity(){
        return quantity;
    }

    public void setQuantity(Integer quantity){
        this.quantity = quantity;
    }

    public LocalDate getServiceDate(){
        return serviceDate;
    }

    public void setServiceDate(LocalDate serviceDate){
        this.serviceDate = serviceDate;
    }

    public Integer getExtraServiceId(){
        return extraServiceId;
    }

    public void setExtraServiceId(Integer extraServiceId){
        this.extraServiceId = extraServiceId;
    }

}