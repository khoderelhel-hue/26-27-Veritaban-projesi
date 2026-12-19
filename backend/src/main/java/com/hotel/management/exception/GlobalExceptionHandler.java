package com.hotel.management.exception;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.validation.FieldError;

import java.util.ArrayList;
import java.util.List;

@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(DuplicateRoomNumberException.class)
    public ResponseEntity<String> handleDuplicateRoomNumber(DuplicateRoomNumberException exception) {
        return ResponseEntity.status(HttpStatus.CONFLICT).body(exception.getMessage());
    }

    @ExceptionHandler(InvalidRoomTypeException.class)
    public ResponseEntity<String> handleInvalidRoomType(InvalidRoomTypeException exception){
        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(exception.getMessage());
    }

    @ExceptionHandler(InvalidRoomStatusException.class)
    public ResponseEntity<String> handleInvalidRoomStatus(InvalidRoomStatusException exception){
        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(exception.getMessage());
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<List<String>> handleValidationError(MethodArgumentNotValidException exception){

        List<String> messages = new ArrayList<>();

        for(FieldError error : exception.getBindingResult().getFieldErrors()){
            messages.add(error.getField() + ": " + error.getDefaultMessage());
        }

        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(messages);
    }

    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<List<String>> handleUnreadableRequestBody(
            HttpMessageNotReadableException exception) {

        List<String> messages = List.of("Request body is invalid. Check JSON syntax and field value types.");

        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(messages);
    }

    @ExceptionHandler(DuplicateGuestIdentityException.class)
    public ResponseEntity<String> handleDuplicateGuestIdentity(
            DuplicateGuestIdentityException exception){
        return ResponseEntity.status(HttpStatus.CONFLICT).body(exception.getMessage());
    }

    @ExceptionHandler(InvalidReservationDateException.class)
    public ResponseEntity<String> handleInvalidReservationDate(
            InvalidReservationDateException exception) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(exception.getMessage());
    }

    @ExceptionHandler(RoomUnavailableException.class)
    public ResponseEntity<String> handleRoomUnavailable(
            RoomUnavailableException exception){
        return ResponseEntity.status(HttpStatus.CONFLICT).body(exception.getMessage());
    }

    @ExceptionHandler(InvalidGuestCountException.class)
    public ResponseEntity<String> handleInvalidGuestCount(
            InvalidGuestCountException exception) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(exception.getMessage());
    }

    @ExceptionHandler(InvalidReservationStatusException.class)
    public ResponseEntity<String> handleInvalidReservationStatus(
            InvalidReservationStatusException exception) {
        return ResponseEntity.status(HttpStatus.CONFLICT).body(exception.getMessage());
    }

    @ExceptionHandler(ResponseStatusException.class)
    public ResponseEntity<String> handleResponseStatusException(ResponseStatusException exception){
        return ResponseEntity.status(exception.getStatusCode()).body(exception.getReason());
    }
}