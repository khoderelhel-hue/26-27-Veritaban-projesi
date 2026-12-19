package com.hotel.management.service;

import com.hotel.management.entity.SeasonalPrice;
import com.hotel.management.repository.RoomTypeRepository;
import com.hotel.management.repository.SeasonalPriceRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class SeasonalPriceService {

    private final SeasonalPriceRepository seasonalPriceRepository;
    private final RoomTypeRepository roomTypeRepository;

    public SeasonalPriceService(
            SeasonalPriceRepository seasonalPriceRepository,
            RoomTypeRepository roomTypeRepository) {
        this.seasonalPriceRepository = seasonalPriceRepository;
        this.roomTypeRepository = roomTypeRepository;
    }

    public List<SeasonalPrice> findAllSeasonalPrices() {
        return seasonalPriceRepository.findAll();
    }

    public Optional<SeasonalPrice> findSeasonalPriceById(Integer id) {
        return seasonalPriceRepository.findById(id);
    }

    @Transactional
    public SeasonalPrice createSeasonalPrice(
            LocalDate startDate,
            LocalDate endDate,
            BigDecimal nightlyRate,
            Integer roomTypeId) {

        if(startDate == null || endDate == null){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Start and end dates are required");
        }

        if(startDate.isAfter(endDate)){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Start date cannot be after end date");
        }

        if(nightlyRate == null || nightlyRate.compareTo(BigDecimal.ZERO) <= 0){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Nightly rate must be greater than zero");
        }

        if(roomTypeId == null || roomTypeId <= 0){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Room type ID must be positive");
        }

        if(roomTypeRepository.findById(roomTypeId).isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Room type not found");
        }

        boolean overlappingPrice =
                seasonalPriceRepository.existsByRoomTypeIdAndStartDateLessThanEqualAndEndDateGreaterThanEqual(
                                roomTypeId,
                                endDate,
                                startDate
                        );

        if(overlappingPrice){
            throw new ResponseStatusException(
                    HttpStatus.CONFLICT, "Seasonal price dates overlap with an existing price for this room type");
        }

        SeasonalPrice seasonalPrice = new SeasonalPrice(startDate, endDate, nightlyRate, roomTypeId);

        return seasonalPriceRepository.save(seasonalPrice);
    }
}