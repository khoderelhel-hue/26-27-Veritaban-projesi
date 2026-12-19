package com.hotel.management.controller;

import com.hotel.management.dto.RegisterGuestAccountRequest;
import com.hotel.management.entity.UserAccount;
import com.hotel.management.service.UserAccountService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import com.hotel.management.dto.CreateGuestProfileRequest;
import com.hotel.management.entity.Guest;
import java.security.Principal;

@RestController
@RequestMapping("/api/user-accounts")
public class UserAccountController {

    private final UserAccountService userAccountService;

    public UserAccountController(UserAccountService userAccountService) {
        this.userAccountService = userAccountService;
    }

    @PostMapping("/register")
    public ResponseEntity<UserAccount> registerGuestAccount(
            @Valid @RequestBody RegisterGuestAccountRequest request) {

        UserAccount account = userAccountService.registerGuestAccount(request.getUsername(), request.getPassword());

        return ResponseEntity.status(HttpStatus.CREATED).body(account);
    }

    @PostMapping("/guest-profile")
    public ResponseEntity<Guest> createGuestProfile(
            @Valid @RequestBody CreateGuestProfileRequest request,
            Principal principal) {

        Guest guest = userAccountService.createGuestProfile(
                principal.getName(),
                request.getFirstName(),
                request.getLastName(),
                request.getIdentityNumber(),
                request.getPhone(),
                request.getEmail(),
                request.getBirthDate()
        );

        return ResponseEntity.status(HttpStatus.CREATED).body(guest);
    }
}