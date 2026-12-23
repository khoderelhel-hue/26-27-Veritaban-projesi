package com.hotel.management.exception;

public class InvalidRoomTypeException extends RuntimeException {

    public InvalidRoomTypeException(Integer roomTypeId){
        super("Room type with ID " + roomTypeId + " does not exist.");
    }
}