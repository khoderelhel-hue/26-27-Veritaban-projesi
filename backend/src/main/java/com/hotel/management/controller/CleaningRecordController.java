package com.hotel.management.controller;

import com.hotel.management.entity.CleaningRecord;
import com.hotel.management.service.CleaningRecordService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api")
public class CleaningRecordController {

    private final CleaningRecordService cleaningRecordService;

    public CleaningRecordController(CleaningRecordService cleaningRecordService) {
        this.cleaningRecordService = cleaningRecordService;
    }

    @GetMapping("/cleaning-records")
    public List<CleaningRecord> getAllCleaningRecords() {
        return cleaningRecordService.findAllCleaningRecords();
    }

    @GetMapping("/cleaning-records/{id}")
    public ResponseEntity<CleaningRecord> getCleaningRecordById(@PathVariable Integer id) {

        Optional<CleaningRecord> record = cleaningRecordService.findCleaningRecordById(id);

        if(record.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(record.get());
    }

    @GetMapping("/rooms/{roomId}/cleaning-records")
    public List<CleaningRecord> getCleaningRecordsByRoomId(@PathVariable Integer roomId) {

        return cleaningRecordService.findCleaningRecordsByRoomId(roomId);
    }

    @PostMapping("/rooms/{roomId}/cleaning-records")
    public ResponseEntity<CleaningRecord> createCleaningRecord(
            @PathVariable Integer roomId,
            @RequestParam Integer employeeId) {

        CleaningRecord record = cleaningRecordService.createCleaningRecord(roomId, employeeId);

        return ResponseEntity.status(HttpStatus.CREATED).body(record);
    }

    @PatchMapping("/cleaning-records/{id}/start")
    public ResponseEntity<CleaningRecord> startCleaning(@PathVariable Integer id) {

        CleaningRecord record = cleaningRecordService.startCleaning(id);
        return ResponseEntity.ok(record);
    }

    @PatchMapping("/cleaning-records/{id}/complete")
    public ResponseEntity<CleaningRecord> completeCleaning(@PathVariable Integer id) {

        CleaningRecord record = cleaningRecordService.completeCleaning(id);
        return ResponseEntity.ok(record);
    }

    @PatchMapping("/cleaning-records/{id}/cancel")
    public ResponseEntity<CleaningRecord> cancelCleaning(@PathVariable Integer id) {

        CleaningRecord record = cleaningRecordService.cancelCleaning(id);
        return ResponseEntity.ok(record);
    }
}