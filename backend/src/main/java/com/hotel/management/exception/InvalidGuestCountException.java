package com.hotel.management.exception;

public class InvalidGuestCountException extends RuntimeException {

    public InvalidGuestCountException() {
        super("Guest count must be at least 1.");
    }
}