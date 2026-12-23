package com.hotel.management.service;

import com.hotel.management.entity.UserAccount;
import com.hotel.management.repository.UserAccountRepository;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import com.hotel.management.entity.Guest;
import com.hotel.management.repository.GuestRepository;

import java.time.LocalDate;
import java.util.Optional;


@Service
public class UserAccountService {

    private final UserAccountRepository userAccountRepository;
    private final PasswordEncoder passwordEncoder;
    private final GuestRepository guestRepository;

    public UserAccountService(
            UserAccountRepository userAccountRepository,
            GuestRepository guestRepository,
            PasswordEncoder passwordEncoder) {
        this.userAccountRepository = userAccountRepository;
        this.guestRepository = guestRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Transactional
    public UserAccount registerGuestAccount(String username, String password) {

        if(userAccountRepository.existsByUsername(username)){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Username already exists");
        }

        String passwordHash = passwordEncoder.encode(password);

        UserAccount account = new UserAccount(
                username,
                passwordHash,
                "Misafir",
                null,
                null);

        return userAccountRepository.save(account);
    }

    @Transactional
    public Guest createGuestProfile(
            String username,
            String firstName,
            String lastName,
            String identityNumber,
            String phone,
            String email,
            LocalDate birthDate) {

        Optional<UserAccount> accountResult =
                userAccountRepository.findByUsername(username);

        if(accountResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "User account not found");
        }

        UserAccount account = accountResult.get();

        if(!"Misafir".equals(account.getRole())){
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Only guest accounts can create a guest profile");
        }

        if(account.getGuestId() != null){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "This account already has a guest profile");
        }

        if(guestRepository.existsByIdentityNumber(identityNumber)){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "This identity number is already registered");
        }

        Guest guest = new Guest(
                firstName,
                lastName,
                identityNumber,
                phone,
                email,
                birthDate);

        guestRepository.save(guest);

        account.linkGuest(guest.getId());
        userAccountRepository.save(account);

        return guest;
    }
}