package com.hotel.management.controller;

import com.hotel.management.entity.RoomType;
import com.hotel.management.service.RoomTypeService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/room-types")
public class RoomTypeController {

    private final RoomTypeService roomTypeService;

    public RoomTypeController(RoomTypeService roomTypeService) {
        this.roomTypeService = roomTypeService;
    }

    @GetMapping("/{id}")
    public ResponseEntity<RoomType> getRoomTypeById(@PathVariable Integer id) {
        Optional<RoomType> roomType = roomTypeService.findRoomTypeById(id);

        if (roomType.isPresent()) {
            return ResponseEntity.ok(roomType.get());
        }

        return ResponseEntity.notFound().build();
    }

    @GetMapping
    public List<RoomType> getAllRoomTypes() {
        return roomTypeService.findAllRoomTypes();
    }
}