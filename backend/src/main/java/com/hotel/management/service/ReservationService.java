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

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Service
public class ReservationService {

    private final ReservationRepository reservationRepository;
    private final GuestRepository guestRepository;
    private final RoomRepository roomRepository;
    private final RoomTypeRepository roomTypeRepository;

    public ReservationService(
            ReservationRepository reservationRepository,
            GuestRepository guestRepository,
            RoomRepository roomRepository,
            RoomTypeRepository roomTypeRepository) {
        this.reservationRepository = reservationRepository;
        this.guestRepository = guestRepository;
        this.roomRepository = roomRepository;
        this.roomTypeRepository = roomTypeRepository;
    }


    public Optional<Reservation> findReservationById(Integer id) {
        return reservationRepository.findById(id);
    }

    public List<Reservation> findAllReservations() {
        return reservationRepository.findAll();
    }


    public Optional<Reservation> createReservation(CreateReservationRequest request) {
        if (!request.getPlannedCheckOutDate()
                .isAfter(request.getPlannedCheckInDate())) {
            throw new InvalidReservationDateException();
        }

        if (!guestRepository.existsById(request.getGuestId())
                || !roomRepository.existsById(request.getRoomId())) {
            return Optional.empty();
        }


        List<Room> availableRooms = findAvailableRooms(
                request.getPlannedCheckInDate(),
                request.getPlannedCheckOutDate(),
                request.getGuestCount()
        );

        boolean selectedRoomIsAvailable = false;

        for (Room availableRoom : availableRooms) {
            if(availableRoom.getId().equals(request.getRoomId())) {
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
                request.getGuestId(),
                request.getRoomId()
        );

        return Optional.of(reservationRepository.save(reservation));
    }


    public Optional<Reservation> cancelReservation(Integer id) {
        Optional<Reservation> reservation = reservationRepository.findById(id);

        if (reservation.isEmpty()) {
            return Optional.empty();
        }

        Reservation existingReservation = reservation.get();
        existingReservation.cancel();

        return Optional.of(reservationRepository.save(existingReservation));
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



    public Optional<Reservation> updateReservation(Integer id, UpdateReservationRequest request) {

        if (!request.getPlannedCheckOutDate().isAfter(request.getPlannedCheckInDate())) {
            throw new InvalidReservationDateException();
        }

        Optional<Reservation> existingReservation = reservationRepository.findById(id);

        if(existingReservation.isEmpty()){
            return Optional.empty();
        }

        if(!guestRepository.existsById(request.getGuestId()) || !roomRepository.existsById(request.getRoomId())) {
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

        Reservation reservation = existingReservation.get();
        reservation.updateReservationDetails(
                request.getGuestCount(),
                request.getPlannedCheckInDate(),
                request.getPlannedCheckOutDate(),
                request.getGuestId(),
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


}