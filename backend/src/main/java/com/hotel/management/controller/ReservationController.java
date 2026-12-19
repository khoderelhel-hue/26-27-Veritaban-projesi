package com.hotel.management.controller;

import com.hotel.management.entity.Room;
import com.hotel.management.service.ReservationService;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PatchMapping;

import com.hotel.management.dto.CreateReservationRequest;
import com.hotel.management.entity.Reservation;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import java.util.Optional;
import com.hotel.management.dto.UpdateReservationRequest;
import org.springframework.web.bind.annotation.PutMapping;
import java.security.Principal;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/reservations")
public class ReservationController {

    private final ReservationService reservationService;

    public ReservationController(ReservationService reservationService) {
        this.reservationService = reservationService;
    }

    @GetMapping("/{id}")
    public ResponseEntity<Reservation> getReservationById(@PathVariable Integer id) {

        Optional<Reservation> reservation = reservationService.findReservationById(id);

        if (reservation.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(reservation.get());
    }

    @GetMapping
    public List<Reservation> getAllReservations() {
        return reservationService.findAllReservations();
    }

    @GetMapping("/available-rooms")
    public List<Room> findAvailableRooms(


            @RequestParam("checkIn")
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate checkIn,

            @RequestParam("checkOut")
            @DateTimeFormat(iso = DateTimeFormat.ISO.DATE)
            LocalDate checkOut,

            @RequestParam("guestCount")
            Integer guestCount
    ){

        return reservationService.findAvailableRooms(checkIn, checkOut, guestCount);
    }


    @PostMapping
    public ResponseEntity<Reservation> createReservation(@Valid @RequestBody CreateReservationRequest request, Principal principal){

        Optional<Reservation> reservation = reservationService.createReservation(request, principal.getName());

        if(reservation.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.status(HttpStatus.CREATED).body(reservation.get());
    }

    @PatchMapping("/{id}/cancel")
    public ResponseEntity<Reservation> cancelReservation(@PathVariable Integer id, Principal principal){

        Optional<Reservation> reservation = reservationService.cancelReservation(id, principal.getName());

        if(reservation.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(reservation.get());
    }

    @PatchMapping("/{id}/confirm")
    public ResponseEntity<Reservation> confirmReservation(@PathVariable Integer id) {
        Optional<Reservation> reservation = reservationService.confirmReservation(id);

        if(reservation.isEmpty()) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(reservation.get());
    }

    @PutMapping("/{id}")
    public ResponseEntity<Reservation> updateReservation(
            @PathVariable Integer id,
            @Valid @RequestBody UpdateReservationRequest request,
            Principal principal) {

        Optional<Reservation> reservation =
                reservationService.updateReservation(id, request, principal.getName());

        if (reservation.isEmpty()) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(reservation.get());
    }

    @GetMapping("/my")
    public List<Reservation> getMyReservations(Principal principal) {
        return reservationService.findReservationsForGuest(principal.getName());
    }


}
