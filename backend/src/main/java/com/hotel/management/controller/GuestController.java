package com.hotel.management.controller;

import com.hotel.management.dto.CreateGuestRequest;
import com.hotel.management.entity.Guest;
import com.hotel.management.service.GuestService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import com.hotel.management.dto.UpdateGuestRequest;

import java.util.Optional;
import java.util.List;

@RestController
@RequestMapping("/api/guests")
public class GuestController {

    private final GuestService guestService;

    public GuestController(GuestService guestService) {
        this.guestService = guestService;
    }

    @GetMapping("/{id}")
    public ResponseEntity<Guest> getGuestById(@PathVariable Integer id){
        Optional<Guest> guest = guestService.findGuestById(id);

        if(guest.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(guest.get());
    }

    @GetMapping
    public List<Guest> getAllGuests() {
        return guestService.findAllGuests();
    }

    @PostMapping
    public ResponseEntity<Guest> createGuest(@Valid @RequestBody CreateGuestRequest request){

        Guest savedGuest = guestService.createGuest(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(savedGuest);
    }


    @PutMapping("/{id}")
    public ResponseEntity<Guest> updateGuest(@PathVariable Integer id, @Valid @RequestBody UpdateGuestRequest request){

        Optional<Guest> updatedGuest = guestService.updateGuest(id, request);

        if (updatedGuest.isEmpty()) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(updatedGuest.get());
    }
}