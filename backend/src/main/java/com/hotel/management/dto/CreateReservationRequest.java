package com.hotel.management.dto;

import jakarta.validation.constraints.NotNull;
import java.time.LocalDate;
import jakarta.validation.constraints.FutureOrPresent;
import jakarta.validation.constraints.Min;

public class CreateReservationRequest {

    @Min(value = 1, message = "Guest count must be at least 1")
    @NotNull(message = "Guest count is required")
    private Integer guestCount;

    @FutureOrPresent(message = "Planned check-in date cannot be in the past")
    @NotNull(message = "Planned check-in date is required")
    private LocalDate plannedCheckInDate;

    @FutureOrPresent(message = "Planned check-out date cannot be in the past")
    @NotNull(message = "Planned check-out date is required")
    private LocalDate plannedCheckOutDate;

    @NotNull(message = "Guest ID is required")
    private Integer guestId;

    @NotNull(message = "Room ID is required")
    private Integer roomId;




    public Integer getGuestCount() {
        return guestCount;
    }

    public void setGuestCount(Integer guestCount) {
        this.guestCount = guestCount;
    }

    public LocalDate getPlannedCheckInDate() {
        return plannedCheckInDate;
    }

    public void setPlannedCheckInDate(LocalDate plannedCheckInDate) {
        this.plannedCheckInDate = plannedCheckInDate;
    }

    public LocalDate getPlannedCheckOutDate() {
        return plannedCheckOutDate;
    }



    public void setPlannedCheckOutDate(LocalDate plannedCheckOutDate) {
        this.plannedCheckOutDate = plannedCheckOutDate;
    }

    public Integer getGuestId() {
        return guestId;
    }

    public void setGuestId(Integer guestId) {
        this.guestId = guestId;
    }

    public Integer getRoomId() {
        return roomId;
    }

    public void setRoomId(Integer roomId) {
        this.roomId = roomId;
    }
}