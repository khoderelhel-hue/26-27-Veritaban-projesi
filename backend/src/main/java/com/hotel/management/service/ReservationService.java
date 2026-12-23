package com.hotel.management.service;

import com.hotel.management.entity.Reservation;
import com.hotel.management.repository.ReservationRepository;
import org.springframework.stereotype.Service;
import com.hotel.management.repository.GuestRepository;
import com.hotel.management.repository.RoomRepository;
import com.hotel.management.repository.RoomTypeRepository;
import com.hotel.management.dto.CreateReservationRequest;
import com.hotel.management.exception.InvalidReservationDateException;
import java.util.Optional;
import com.hotel.management.entity.Room;
import com.hotel.management.entity.RoomType;
import com.hotel.management.exception.RoomUnavailableException;
import com.hotel.management.exception.InvalidGuestCountException;
import com.hotel.management.dto.UpdateReservationRequest;
import com.hotel.management.exception.InvalidReservationStatusException;
import com.hotel.management.entity.UserAccount;
import com.hotel.management.repository.UserAccountRepository;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import com.hotel.management.repository.StayRepository;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Service
public class ReservationService {

    private final ReservationRepository reservationRepository;
    private final GuestRepository guestRepository;
    private final RoomRepository roomRepository;
    private final RoomTypeRepository roomTypeRepository;
    private final UserAccountRepository userAccountRepository;
    private final StayRepository stayRepository;

    public ReservationService(
            ReservationRepository reservationRepository,
            GuestRepository guestRepository,
            RoomRepository roomRepository,
            RoomTypeRepository roomTypeRepository,
            UserAccountRepository userAccountRepository,
            StayRepository stayRepository) {
        this.reservationRepository = reservationRepository;
        this.guestRepository = guestRepository;
        this.roomRepository = roomRepository;
        this.roomTypeRepository = roomTypeRepository;
        this.userAccountRepository = userAccountRepository;
        this.stayRepository = stayRepository;
    }


    public Optional<Reservation> findReservationById(Integer id) {
        return reservationRepository.findById(id);
    }

    public List<Reservation> findAllReservations() {
        return reservationRepository.findAll();
    }


    public Optional<Reservation> createReservation(CreateReservationRequest request, String username) {

        Optional<UserAccount> accountResult = userAccountRepository.findByUsername(username);

        if(accountResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "User account not found");
        }

        UserAccount account = accountResult.get();
        Integer guestId;

        if("Misafir".equals(account.getRole())){
            guestId = account.getGuestId();

            if (guestId == null) {
                throw new ResponseStatusException(
                        HttpStatus.CONFLICT, "Create a guest profile before making a reservation");
            }
        }
        else if("Resepsiyon".equals(account.getRole()) || "Yonetici".equals(account.getRole())){

            guestId = request.getGuestId();

            if(guestId == null){
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Guest ID is required");
            }

        }
        else{
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "You cannot create a reservation");
        }


        if(!request.getPlannedCheckOutDate().isAfter(request.getPlannedCheckInDate())){
            throw new InvalidReservationDateException();
        }

        if(!guestRepository.existsById(guestId) || !roomRepository.existsById(request.getRoomId())){
            return Optional.empty();
        }

        List<Room> availableRooms = findAvailableRooms(
                request.getPlannedCheckInDate(),
                request.getPlannedCheckOutDate(),
                request.getGuestCount()
        );

        boolean selectedRoomIsAvailable = false;

        for (Room room : availableRooms) {
            if (room.getId().equals(request.getRoomId())) {
                selectedRoomIsAvailable = true;
                break;
            }
        }

        if (!selectedRoomIsAvailable) {
            throw new RoomUnavailableException();
        }

        Reservation reservation = new Reservation(
                request.getGuestCount(),
                "Beklemede",
                request.getPlannedCheckInDate(),
                request.getPlannedCheckOutDate(),
                guestId,
                request.getRoomId()
        );

        return Optional.of(reservationRepository.save(reservation));
    }


    public Optional<Reservation> cancelReservation(Integer id, String username) {
        Optional<UserAccount> accountResult = userAccountRepository.findByUsername(username);

        if(accountResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "User account not found");
        }

        UserAccount account = accountResult.get();

        Optional<Reservation> reservationResult = reservationRepository.findById(id);

        if(reservationResult.isEmpty()) {
            return Optional.empty();
        }

        Reservation reservation = reservationResult.get();

        if("Misafir".equals(account.getRole())){
            Integer guestId = account.getGuestId();

            if(guestId == null){
                throw new ResponseStatusException(HttpStatus.CONFLICT, "Guest profile has not been created");
            }

            if(!guestId.equals(reservation.getGuestId())){
                return Optional.empty();
            }
        } else if(!"Resepsiyon".equals(account.getRole())
                && !"Yonetici".equals(account.getRole())){
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "You cannot cancel this reservation");
        }

        if(!"Beklemede".equals(reservation.getStatus()) && !"Onaylandi".equals(reservation.getStatus())) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "This reservation cannot be cancelled");
        }
        if (stayRepository.existsByReservationId(id)) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "A reservation cannot be cancelled after check-in");
        }


        reservation.cancel();
        return Optional.of(reservationRepository.save(reservation));
    }


    public Optional<Reservation> confirmReservation(Integer id){
        Optional<Reservation> reservation = reservationRepository.findById(id);

        if (reservation.isEmpty()) {
            return Optional.empty();
        }


        Reservation existingReservation = reservation.get();

        if (!"Beklemede".equals(existingReservation.getStatus())) {
            throw new InvalidReservationStatusException();
        }

        existingReservation.confirm();

        return Optional.of(reservationRepository.save(existingReservation));
    }



    public Optional<Reservation> updateReservation(Integer id, UpdateReservationRequest request, String username) {

        Optional<UserAccount> accountResult = userAccountRepository.findByUsername(username);

        if(accountResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "User account not found");
        }

        UserAccount account = accountResult.get();

        Optional<Reservation> reservationResult = reservationRepository.findById(id);

        if(reservationResult.isEmpty()){
            return Optional.empty();
        }

        Reservation reservation = reservationResult.get();
        Integer guestId;

        if("Misafir".equals(account.getRole())){
            guestId = account.getGuestId();

            if(guestId == null) {
                throw new ResponseStatusException(HttpStatus.CONFLICT, "Guest profile has not been created");
            }

            if(!guestId.equals(reservation.getGuestId())){
                return Optional.empty();
            }

            if (!reservation.getPlannedCheckInDate().isAfter(LocalDate.now())
                    || !request.getPlannedCheckInDate().isAfter(LocalDate.now())) {

                throw new ResponseStatusException(
                        HttpStatus.CONFLICT, "Reservation can only be updated before check-in");
            }
        }
        else if("Resepsiyon".equals(account.getRole()) || "Yonetici".equals(account.getRole())) {
            guestId = request.getGuestId();

            if(guestId == null){
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Guest ID is required");
            }
        }
        else {
            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN, "You cannot update this reservation");
        }

        if(!"Beklemede".equals(reservation.getStatus())) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "This reservation cannot be updated");
        }

        if (!request.getPlannedCheckOutDate().isAfter(request.getPlannedCheckInDate())) {
            throw new InvalidReservationDateException();
        }

        if(!guestRepository.existsById(guestId) || !roomRepository.existsById(request.getRoomId())){
            return Optional.empty();
        }

        List<Room> availableRooms = findAvailableRooms(
                request.getPlannedCheckInDate(),
                request.getPlannedCheckOutDate(),
                request.getGuestCount(),
                id
        );

        boolean selectedRoomIsAvailable = false;

        for(Room room : availableRooms){
            if(room.getId().equals(request.getRoomId())){
                selectedRoomIsAvailable = true;
                break;
            }
        }

        if(!selectedRoomIsAvailable){
            throw new RoomUnavailableException();
        }

        reservation.updateReservationDetails(
                request.getGuestCount(),
                request.getPlannedCheckInDate(),
                request.getPlannedCheckOutDate(),
                guestId,
                request.getRoomId()
        );

        return Optional.of(reservationRepository.save(reservation));
    }




    public List<Room> findAvailableRooms(LocalDate checkIn, LocalDate checkOut, Integer guestCount) {
        return findAvailableRooms(checkIn, checkOut, guestCount, null);
    }


    private List<Room> findAvailableRooms(
            LocalDate checkIn,
            LocalDate checkOut,
            Integer guestCount,
            Integer excludedReservationId){


        if (guestCount == null || guestCount < 1) {
            throw new InvalidGuestCountException();
        }

        if (!checkOut.isAfter(checkIn)) {
            throw new InvalidReservationDateException();
        }

        List<Reservation> reservations = reservationRepository.findByStatusNot("Iptal");

        List<Room> availableRooms = new ArrayList<>();

        for(Room room : roomRepository.findAll()) {

            if ("Bakimda".equals(room.getStatus())) {
                continue;
            }


            Optional<RoomType> roomType = roomTypeRepository.findById(room.getRoomTypeId());

            if(roomType.isEmpty() || roomType.get().getCapacity() < guestCount){
                continue;
            }

            boolean hasDateConflict = false;

            for(Reservation reservation : reservations) {

                if (excludedReservationId != null && reservation.getId().equals(excludedReservationId)) {
                    continue;
                }

                boolean sameRoom = reservation.getRoomId().equals(room.getId());

                boolean datesOverlap =
                        reservation.getPlannedCheckInDate().isBefore(checkOut)
                                && reservation.getPlannedCheckOutDate().isAfter(checkIn);

                if (sameRoom && datesOverlap) {
                    hasDateConflict = true;
                    break;
                }
            }

            if (!hasDateConflict) {
                availableRooms.add(room);
            }
        }

        return availableRooms;
    }


    public List<Reservation> findReservationsForGuest(String username) {
        Optional<UserAccount> accountResult = userAccountRepository.findByUsername(username);

        if(accountResult.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "User account not found");
        }

        UserAccount account = accountResult.get();

        if (!"Misafir".equals(account.getRole())) {
            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN, "Only guests can use this endpoint");
        }

        if (account.getGuestId() == null) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "Guest profile has not been created");
        }

        return reservationRepository.findByGuestId(account.getGuestId());
    }


}