package com.hotel.management.controller;

import com.hotel.management.entity.Stay;
import com.hotel.management.service.StayService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/stays")
public class StayController {

    private final StayService stayService;

    public StayController(StayService stayService) {
        this.stayService = stayService;
    }

    @GetMapping
    public List<Stay> getAllStays() {
        return stayService.findAllStays();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Stay> getStayById(@PathVariable Integer id) {
        Optional<Stay> stay = stayService.findStayById(id);

        if(stay.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(stay.get());
    }

    @PostMapping("/{reservationId}/check-in")
    public ResponseEntity<Stay> checkIn(
            @PathVariable Integer reservationId,
            @RequestParam Integer employeeId) {

        Stay stay = stayService.checkIn(reservationId, employeeId);
        return ResponseEntity.status(HttpStatus.CREATED).body(stay);
    }

    @PatchMapping("/{stayId}/check-out")
    public ResponseEntity<Stay> checkOut(
            @PathVariable Integer stayId,
            @RequestParam Integer employeeId) {

        Stay stay = stayService.checkOut(stayId, employeeId);
        return ResponseEntity.ok(stay);
    }


}