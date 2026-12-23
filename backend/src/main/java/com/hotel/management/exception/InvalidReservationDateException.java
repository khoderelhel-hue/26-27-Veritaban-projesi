package com.hotel.management.exception;

public class InvalidReservationDateException extends RuntimeException {

    public InvalidReservationDateException() {
        super("Planned check-out date must be after planned check-in date.");
    }
}