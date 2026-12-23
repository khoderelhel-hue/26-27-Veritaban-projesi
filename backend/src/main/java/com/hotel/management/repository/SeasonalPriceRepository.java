package com.hotel.management.repository;

import com.hotel.management.entity.SeasonalPrice;
import org.springframework.data.jpa.repository.JpaRepository;

import java.time.LocalDate;
import java.util.List;

public interface SeasonalPriceRepository
        extends JpaRepository<SeasonalPrice, Integer> {

    List<SeasonalPrice> findByRoomTypeIdAndStartDateLessThanEqualAndEndDateGreaterThanEqual(
            Integer roomTypeId,
            LocalDate dateForStart,
            LocalDate dateForEnd
    );

    boolean existsByRoomTypeIdAndStartDateLessThanEqualAndEndDateGreaterThanEqual(
            Integer roomTypeId,
            LocalDate proposedEndDate,
            LocalDate proposedStartDate
    );

}