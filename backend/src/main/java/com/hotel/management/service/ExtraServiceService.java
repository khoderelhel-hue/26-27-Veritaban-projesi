package com.hotel.management.service;

import com.hotel.management.entity.ExtraService;
import com.hotel.management.repository.ExtraServiceRepository;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Optional;

@Service
public class ExtraServiceService {

    private final ExtraServiceRepository extraServiceRepository;

    public ExtraServiceService(ExtraServiceRepository extraServiceRepository){
        this.extraServiceRepository = extraServiceRepository;
    }

    public List<ExtraService> findAllExtraServices(){
        return extraServiceRepository.findAll();
    }

    public Optional<ExtraService> findExtraServiceById(Integer id) {
        return extraServiceRepository.findById(id);
    }

    public ExtraService createExtraService(String name, BigDecimal unitPrice){
        ExtraService extraService = new ExtraService(name, unitPrice);
        return extraServiceRepository.save(extraService);
    }
}