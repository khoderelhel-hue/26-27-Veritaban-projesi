package com.hotel.management.controller;

import com.hotel.management.dto.CreateSeasonalPriceRequest;
import com.hotel.management.entity.SeasonalPrice;
import com.hotel.management.service.SeasonalPriceService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/seasonal-prices")
public class SeasonalPriceController {

    private final SeasonalPriceService seasonalPriceService;

    public SeasonalPriceController(SeasonalPriceService seasonalPriceService) {
        this.seasonalPriceService = seasonalPriceService;
    }

    @GetMapping
    public List<SeasonalPrice> getAllSeasonalPrices() {
        return seasonalPriceService.findAllSeasonalPrices();
    }

    @GetMapping("/{id}")
    public ResponseEntity<SeasonalPrice> getSeasonalPriceById(
            @PathVariable Integer id) {

        Optional<SeasonalPrice> seasonalPrice =
                seasonalPriceService.findSeasonalPriceById(id);

        if(seasonalPrice.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(seasonalPrice.get());
    }

    @PostMapping
    public ResponseEntity<SeasonalPrice> createSeasonalPrice(@Valid @RequestBody CreateSeasonalPriceRequest request) {

        SeasonalPrice seasonalPrice = seasonalPriceService.createSeasonalPrice(
                        request.getStartDate(),
                        request.getEndDate(),
                        request.getNightlyRate(),
                        request.getRoomTypeId()
                        );

        return ResponseEntity.status(HttpStatus.CREATED).body(seasonalPrice);
    }


}