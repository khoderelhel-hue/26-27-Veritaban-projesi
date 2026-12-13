package com.hotel.management.exception;

public class InvalidReservationStatusException extends RuntimeException {
    public InvalidReservationStatusException() {
        super("Only pending reservations can be confirmed.");
    }
}