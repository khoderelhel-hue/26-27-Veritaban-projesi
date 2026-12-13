package com.hotel.management.service;


import com.hotel.management.entity.Room;
import com.hotel.management.repository.RoomRepository;
import com.hotel.management.dto.CreateRoomRequest;
import org.jspecify.annotations.NonNull;
import org.springframework.stereotype.Service;
import com.hotel.management.dto.UpdateRoomRequest;
import com.hotel.management.exception.DuplicateRoomNumberException;
import com.hotel.management.repository.RoomTypeRepository;
import com.hotel.management.exception.InvalidRoomTypeException;
import com.hotel.management.exception.InvalidRoomStatusException;

import java.util.Optional;
import java.util.List;

@Service
public class RoomService {

    private final RoomRepository roomRepository;
    private final RoomTypeRepository roomTypeRepository;

    public RoomService(RoomRepository roomRepository, RoomTypeRepository roomTypeRepository){

        this.roomRepository = roomRepository;
        this.roomTypeRepository = roomTypeRepository;
    }



    public Optional<Room> findRoomById(Integer id){
        return roomRepository.findById(id);
    }



    public List<Room> findAllRooms(){
        return roomRepository.findAll();
    }



    private boolean isValidRoomStatus(String status){
        return "Bos".equals(status)
                || "Dolu".equals(status)
                || "Temizlikte".equals(status)
                || "Bakimda".equals(status);
    }



    public Room createRoom(@NonNull CreateRoomRequest request){

        if(roomRepository.existsByRoomNumber(request.getRoomNumber())){
            throw new DuplicateRoomNumberException(request.getRoomNumber());
        }

        if(request.getRoomTypeId() == null || !roomTypeRepository.existsById(request.getRoomTypeId())){
            throw new InvalidRoomTypeException(request.getRoomTypeId());
        }

        if (!isValidRoomStatus(request.getStatus())){
            throw new InvalidRoomStatusException(request.getStatus());
        }

        Room room = new Room(
                request.getRoomNumber(),
                request.getFloor(),
                request.getStatus(),
                request.getRoomTypeId()
                );

        return roomRepository.save(room);
    }



    public Optional<Room> updateRoom(Integer id, UpdateRoomRequest request){

        Optional<Room> existingRoom = roomRepository.findById(id);

        if(existingRoom.isEmpty()){
            return Optional.empty();
        }
        if(roomRepository.existsByRoomNumberAndIdNot(request.getRoomNumber(), id)){
            throw new DuplicateRoomNumberException(request.getRoomNumber());
        }
        if(request.getRoomTypeId() == null || !roomTypeRepository.existsById(request.getRoomTypeId())){
            throw new InvalidRoomTypeException(request.getRoomTypeId());
        }
        if (!isValidRoomStatus(request.getStatus())) {
            throw new InvalidRoomStatusException(request.getStatus());
        }

        Room room = existingRoom.get();
        room.updateRoomDetails(
                request.getRoomNumber(),
                request.getFloor(),
                request.getStatus(),
                request.getRoomTypeId()
        );

        return Optional.of(roomRepository.save(room));
    }




    public boolean deleteRoom(Integer id) {
        if(!roomRepository.existsById(id)){
            return false;
        }

        roomRepository.deleteById(id);
        return true;
    }


}
