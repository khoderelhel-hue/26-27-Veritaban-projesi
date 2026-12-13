package com.hotel.management.exception;

public class RoomUnavailableException extends RuntimeException {

    public RoomUnavailableException() {
        super("The selected room is not available for the requested dates or guest count.");
    }
}