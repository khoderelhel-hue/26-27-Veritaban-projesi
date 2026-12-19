package com.hotel.management.service;

import com.hotel.management.entity.ExtraService;
import com.hotel.management.entity.Stay;
import com.hotel.management.entity.StayServiceUsage;
import com.hotel.management.repository.ExtraServiceRepository;
import com.hotel.management.repository.StayRepository;
import com.hotel.management.repository.StayServiceUsageRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class StayServiceUsageService {

    private final StayServiceUsageRepository usageRepository;
    private final StayRepository stayRepository;
    private final ExtraServiceRepository extraServiceRepository;

    public StayServiceUsageService(
            StayServiceUsageRepository usageRepository,
            StayRepository stayRepository,
            ExtraServiceRepository extraServiceRepository) {
        this.usageRepository = usageRepository;
        this.stayRepository = stayRepository;
        this.extraServiceRepository = extraServiceRepository;
    }

    public List<StayServiceUsage> findAllUsages() {
        return usageRepository.findAll();
    }

    public Optional<StayServiceUsage> findUsageById(Integer id) {
        return usageRepository.findById(id);
    }

    public List<StayServiceUsage> findUsagesByStayId(Integer stayId) {
        if (stayRepository.findById(stayId).isEmpty()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Stay not found");
        }

        return usageRepository.findByStayId(stayId);
    }

    @Transactional
    public StayServiceUsage addServiceToStay(
            Integer quantity,
            LocalDate serviceDate,
            Integer stayId,
            Integer extraServiceId) {

        if(quantity == null || quantity <= 0){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Quantity must be greater than zero");
        }

        if(serviceDate == null || serviceDate.isAfter(LocalDate.now())){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Service date cannot be in the future");
        }

        Optional<Stay> stayResult = stayRepository.findById(stayId);

        if(stayResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Stay not found");
        }

        Stay stay = stayResult.get();

        if(stay.getActualCheckOut() != null) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Cannot add a service to a checked-out stay");
        }

        if(serviceDate.isBefore(stay.getActualCheckIn().toLocalDate())){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Service date cannot be before check-in");
        }

        if(extraServiceRepository.findById(extraServiceId).isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Extra service not found");
        }

        StayServiceUsage usage = new StayServiceUsage(quantity, serviceDate, stayId, extraServiceId);

        return usageRepository.save(usage);
    }
}