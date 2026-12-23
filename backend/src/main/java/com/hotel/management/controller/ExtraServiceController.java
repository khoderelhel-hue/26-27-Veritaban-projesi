package com.hotel.management.controller;

import com.hotel.management.dto.CreateExtraServiceRequest;
import com.hotel.management.entity.ExtraService;
import com.hotel.management.service.ExtraServiceService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/extra-services")
public class ExtraServiceController {

    private final ExtraServiceService extraServiceService;

    public ExtraServiceController(ExtraServiceService extraServiceService){
        this.extraServiceService = extraServiceService;
    }

    @GetMapping
    public List<ExtraService> getAllExtraServices(){
        return extraServiceService.findAllExtraServices();
    }

    @GetMapping("/{id}")
    public ResponseEntity<ExtraService> getExtraServiceById(@PathVariable Integer id){

        Optional<ExtraService> extraService = extraServiceService.findExtraServiceById(id);

        if (extraService.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(extraService.get());
    }

    @PostMapping
    public ResponseEntity<ExtraService> createExtraService(@Valid @RequestBody CreateExtraServiceRequest request){

        ExtraService extraService = extraServiceService.createExtraService(request.getName(), request.getUnitPrice());

        return ResponseEntity.status(HttpStatus.CREATED).body(extraService);
    }

}