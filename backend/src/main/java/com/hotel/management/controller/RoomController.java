package com.hotel.management.controller;


import com.hotel.management.entity.Room;
import com.hotel.management.service.RoomService;
import com.hotel.management.dto.UpdateRoomRequest;
import com.hotel.management.dto.CreateRoomRequest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import jakarta.validation.Valid;

import java.util.Optional;
import java.util.List;


@RestController
@RequestMapping("/api/rooms")
public class RoomController {

    private final RoomService roomService;

    public RoomController(RoomService roomService){
        this.roomService = roomService;
    }


    @GetMapping("/{id}")
    public ResponseEntity<Room> getRoomById(@PathVariable Integer id){

        Optional<Room> room = roomService.findRoomById(id);

        if(room.isPresent()){
            return ResponseEntity.ok(room.get());
        }

        return ResponseEntity.notFound().build();
    }


    @GetMapping
    public List<Room> getAllRooms() {
        return roomService.findAllRooms();
    }


    @PostMapping
    public ResponseEntity<Room> createRoom(@Valid @RequestBody CreateRoomRequest request){
        Room savedRoom = roomService.createRoom(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(savedRoom);
    }


    @PutMapping("/{id}")
    public ResponseEntity<Room> updateRoom(
            @PathVariable Integer id,
            @Valid @RequestBody UpdateRoomRequest request){

        Optional<Room> updatedRoom = roomService.updateRoom(id, request);


        if(updatedRoom.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(updatedRoom.get());
    }


    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteRoom(@PathVariable Integer id) {
        boolean deleted = roomService.deleteRoom(id);

        if (!deleted) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.noContent().build();
    }

}