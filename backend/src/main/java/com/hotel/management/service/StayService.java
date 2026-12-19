package com.hotel.management.service;

import com.hotel.management.entity.Employee;
import com.hotel.management.entity.Reservation;
import com.hotel.management.entity.Room;
import com.hotel.management.entity.Stay;
import com.hotel.management.repository.EmployeeRepository;
import com.hotel.management.repository.ReservationRepository;
import com.hotel.management.repository.RoomRepository;
import com.hotel.management.repository.StayRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import java.time.LocalDate;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
public class StayService {

    private final StayRepository stayRepository;
    private final ReservationRepository reservationRepository;
    private final EmployeeRepository employeeRepository;
    private final RoomRepository roomRepository;

    public StayService(
            StayRepository stayRepository,
            ReservationRepository reservationRepository,
            EmployeeRepository employeeRepository,
            RoomRepository roomRepository) {
        this.stayRepository = stayRepository;
        this.reservationRepository = reservationRepository;
        this.employeeRepository = employeeRepository;
        this.roomRepository = roomRepository;
    }

    public List<Stay> findAllStays(){
        return stayRepository.findAll();
    }

    public Optional<Stay> findStayById(Integer id) {
        return stayRepository.findById(id);
    }

    @Transactional
    public Stay checkIn(Integer reservationId, Integer employeeId) {

        Optional<Reservation> reservationOptional = reservationRepository.findById(reservationId);

        if(reservationOptional.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Reservation not found");
        }

        Reservation reservation = reservationOptional.get();

        if(!"Onaylandi".equals(reservation.getStatus())) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Only confirmed reservations can check in");
        }

        LocalDate today = LocalDate.now();

        if (today.isBefore(reservation.getPlannedCheckInDate())) {
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "Check-in cannot be before the planned check-in date");
        }

        if(!today.isBefore(reservation.getPlannedCheckOutDate())){
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "The planned reservation period has ended");
        }

        if(stayRepository.existsByReservationId(reservationId)){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "A stay already exists for this reservation");
        }

        Optional<Employee> employeeOptional = employeeRepository.findById(employeeId);

        if(employeeOptional.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Employee not found");
        }

        Optional<Room> roomOptional = roomRepository.findById(reservation.getRoomId());

        if (roomOptional.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Room not found");
        }

        Room room = roomOptional.get();

        if(!"Bos".equals(room.getStatus())){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Room is not available for check-in");
        }

        room.markOccupied();
        roomRepository.save(room);

        Stay stay = new Stay(reservationId, employeeId, LocalDateTime.now());

        return stayRepository.save(stay);
    }



    @Transactional
    public Stay checkOut(Integer stayId, Integer employeeId) {
        Optional<Stay> stayOptional = stayRepository.findById(stayId);

        if(stayOptional.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Stay not found");
        }

        Stay stay = stayOptional.get();

        if(stay.getActualCheckOut() != null){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "This stay has already been checked out");
        }

        Optional<Employee> employeeOptional = employeeRepository.findById(employeeId);

        if(employeeOptional.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Employee not found");
        }

        Optional<Reservation> reservationOptional = reservationRepository.findById(stay.getReservationId());

        if(reservationOptional.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Reservation not found");
        }

        Reservation reservation = reservationOptional.get();

        if(!"Onaylandi".equals(reservation.getStatus())){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Only confirmed reservations can check out");
        }

        Optional<Room> roomOptional = roomRepository.findById(reservation.getRoomId());

        if (roomOptional.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Room not found");
        }

        Room room = roomOptional.get();

        stay.setActualCheckOut(LocalDateTime.now());
        stay.setCheckOutEmployeeId(employeeId);

        reservation.complete();
        room.markNeedsCleaning();

        reservationRepository.save(reservation);
        roomRepository.save(room);

        return stayRepository.save(stay);
    }


}