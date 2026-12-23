package com.hotel.management.exception;

public class InvalidRoomStatusException extends RuntimeException {

    public InvalidRoomStatusException(String status){
        super("Invalid room status: " + status + ". Allowed values: Bos, Dolu, Temizlikte, Bakimda.");
    }
}