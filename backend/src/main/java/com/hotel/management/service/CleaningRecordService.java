package com.hotel.management.service;

import com.hotel.management.entity.CleaningRecord;
import com.hotel.management.entity.Employee;
import com.hotel.management.entity.Room;
import com.hotel.management.repository.CleaningRecordRepository;
import com.hotel.management.repository.EmployeeRepository;
import com.hotel.management.repository.RoomRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class CleaningRecordService {

    private final CleaningRecordRepository cleaningRecordRepository;
    private final RoomRepository roomRepository;
    private final EmployeeRepository employeeRepository;

    public CleaningRecordService(
            CleaningRecordRepository cleaningRecordRepository,
            RoomRepository roomRepository,
            EmployeeRepository employeeRepository) {
        this.cleaningRecordRepository = cleaningRecordRepository;
        this.roomRepository = roomRepository;
        this.employeeRepository = employeeRepository;
    }

    public List<CleaningRecord> findAllCleaningRecords() {
        return cleaningRecordRepository.findAll();
    }

    public Optional<CleaningRecord> findCleaningRecordById(Integer id) {
        return cleaningRecordRepository.findById(id);
    }

    public List<CleaningRecord> findCleaningRecordsByRoomId(Integer roomId) {
        if(roomRepository.findById(roomId).isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Room not found");
        }

        return cleaningRecordRepository.findByRoomId(roomId);
    }

    @Transactional
    public CleaningRecord createCleaningRecord(Integer roomId, Integer employeeId) {
        Optional<Room> roomResult = roomRepository.findById(roomId);

        if(roomResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Room not found");
        }

        Room room = roomResult.get();

        if(!"Temizlikte".equals(room.getStatus())){
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "Cleaning record can only be created for a room marked for cleaning");
        }

        Optional<Employee> employeeResult = employeeRepository.findById(employeeId);

        if(employeeResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Employee not found");
        }

        List<CleaningRecord> roomRecords = cleaningRecordRepository.findByRoomId(roomId);

        for(CleaningRecord record : roomRecords){
            if("Beklemede".equals(record.getStatus()) || "Devam ediyor".equals(record.getStatus())) {
                throw new ResponseStatusException(
                        HttpStatus.CONFLICT, "This room already has an active cleaning record");
            }
        }

        CleaningRecord record = new CleaningRecord(LocalDate.now(), roomId, employeeId);

        return cleaningRecordRepository.save(record);
    }

    @Transactional
    public CleaningRecord startCleaning(Integer id) {
        Optional<CleaningRecord> result = cleaningRecordRepository.findById(id);

        if(result.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Cleaning record not found");
        }

        CleaningRecord record = result.get();

        if(!"Beklemede".equals(record.getStatus())){
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "Only a pending cleaning record can be started");
        }

        record.setStatus("Devam ediyor");
        return cleaningRecordRepository.save(record);
    }

    @Transactional
    public CleaningRecord completeCleaning(Integer id) {

        Optional<CleaningRecord> result = cleaningRecordRepository.findById(id);

        if(result.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Cleaning record not found");
        }

        CleaningRecord record = result.get();

        if(!"Devam ediyor".equals(record.getStatus())){
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "Only an ongoing cleaning record can be completed");
        }

        Optional<Room> roomResult = roomRepository.findById(record.getRoomId());

        if(roomResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Room not found");
        }

        Room room = roomResult.get();
        room.updateRoomDetails(
                room.getRoomNumber(),
                room.getFloor(),
                "Bos",
                room.getRoomTypeId());

        roomRepository.save(room);

        record.setStatus("tamamlandi");
        return cleaningRecordRepository.save(record);
    }

    @Transactional
    public CleaningRecord cancelCleaning(Integer id) {

        Optional<CleaningRecord> result = cleaningRecordRepository.findById(id);

        if(result.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Cleaning record not found");
        }

        CleaningRecord record = result.get();

        if("tamamlandi".equals(record.getStatus()) || "Iptal".equals(record.getStatus())){
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "This cleaning record cannot be cancelled");
        }

        record.setStatus("Iptal");
        return cleaningRecordRepository.save(record);
    }
}