package com.hotel.management.controller;

import com.hotel.management.dto.CreateStayServiceUsageRequest;
import com.hotel.management.entity.StayServiceUsage;
import com.hotel.management.service.StayServiceUsageService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
public class StayServiceUsageController {

    private final StayServiceUsageService usageService;

    public StayServiceUsageController(StayServiceUsageService usageService){
        this.usageService = usageService;
    }

    @GetMapping("/api/stay-service-usages")
    public List<StayServiceUsage> getAllUsages(){
        return usageService.findAllUsages();
    }

    @GetMapping("/api/stay-service-usages/{id}")
    public ResponseEntity<StayServiceUsage> getUsageById(@PathVariable Integer id) {

        Optional<StayServiceUsage> usage = usageService.findUsageById(id);

        if(usage.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(usage.get());
    }

    @GetMapping("/api/stays/{stayId}/services")
    public List<StayServiceUsage> getUsagesByStayId(@PathVariable Integer stayId) {
        return usageService.findUsagesByStayId(stayId);
    }

    @PostMapping("/api/stays/{stayId}/services")
    public ResponseEntity<StayServiceUsage> addServiceToStay(
            @PathVariable Integer stayId,
            @Valid @RequestBody CreateStayServiceUsageRequest request) {

        StayServiceUsage usage = usageService.addServiceToStay(
                request.getQuantity(),
                request.getServiceDate(),
                stayId,
                request.getExtraServiceId());

        return ResponseEntity.status(HttpStatus.CREATED).body(usage);
    }
}