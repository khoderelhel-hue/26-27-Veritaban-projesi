package com.hotel.management.service;


import com.hotel.management.repository.GuestRepository;
import org.springframework.stereotype.Service;
import com.hotel.management.dto.CreateGuestRequest;
import com.hotel.management.entity.Guest;
import com.hotel.management.exception.DuplicateGuestIdentityException;
import java.util.List;
import java.util.Optional;
import com.hotel.management.dto.UpdateGuestRequest;


@Service
public class GuestService {

    private final GuestRepository guestRepository;

    public GuestService(GuestRepository guestRepository){
        this.guestRepository = guestRepository;
    }


    public Optional<Guest> findGuestById(Integer id) {
        return guestRepository.findById(id);
    }

    public List<Guest> findAllGuests() {
        return guestRepository.findAll();
    }

    public Guest createGuest(CreateGuestRequest request) {
        if(guestRepository.existsByIdentityNumber(request.getIdentityNumber())){
            throw new DuplicateGuestIdentityException();
        }

        Guest guest = new Guest(
                request.getFirstName(),
                request.getLastName(),
                request.getIdentityNumber(),
                request.getPhone(),
                request.getEmail(),
                request.getBirthDate()
        );

        return guestRepository.save(guest);
    }


    public Optional<Guest> updateGuest(Integer id, UpdateGuestRequest request) {
        Optional<Guest> existingGuest = guestRepository.findById(id);

        if (existingGuest.isEmpty()) {
            return Optional.empty();
        }

        if (guestRepository.existsByIdentityNumberAndIdNot(
                request.getIdentityNumber(), id)) {
            throw new DuplicateGuestIdentityException();
        }

        Guest guest = existingGuest.get();
        guest.updateGuestDetails(
                request.getFirstName(),
                request.getLastName(),
                request.getIdentityNumber(),
                request.getPhone(),
                request.getEmail(),
                request.getBirthDate()
        );

        return Optional.of(guestRepository.save(guest));
    }



}
