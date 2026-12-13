package com.hotel.management.dto;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public class CreateRoomRequest {


    @Size(max = 4, message = "Room number cannot exceed 4 characters")
    @NotBlank(message = "Room number cannot be blank")
    private String roomNumber;
    @NotNull(message = "Floor is required")
    private Integer floor;
    @NotBlank(message = "Room status cannot be blank")
    private String status;
    @NotNull(message = "Room type ID is required")
    private Integer roomTypeId;

    // -------- Get methods-----------------------------------------
    public String getRoomNumber() {
        return roomNumber;
    }

    public Integer getFloor() {
        return floor;
    }

    public String getStatus() {
        return status;
    }

    public Integer getRoomTypeId() {
        return roomTypeId;
    }


    // -------- Set methods-----------------------------------------
    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }

    public void setFloor(Integer floor) {
        this.floor = floor;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public void setRoomTypeId(Integer roomTypeId) {
        this.roomTypeId = roomTypeId;
    }


}
