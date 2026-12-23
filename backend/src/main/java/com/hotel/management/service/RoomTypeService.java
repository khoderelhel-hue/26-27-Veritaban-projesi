package com.hotel.management.service;

import com.hotel.management.entity.RoomType;
import com.hotel.management.repository.RoomTypeRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class RoomTypeService {

    private final RoomTypeRepository roomTypeRepository;

    public RoomTypeService(RoomTypeRepository roomTypeRepository){ this.roomTypeRepository = roomTypeRepository; }



    public Optional<RoomType> findRoomTypeById(Integer id){
        return roomTypeRepository.findById(id);
    }


    public List<RoomType> findAllRoomTypes(){ return roomTypeRepository.findAll(); }


}
