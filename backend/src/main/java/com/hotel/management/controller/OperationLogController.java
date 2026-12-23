package com.hotel.management.controller;

import com.hotel.management.entity.OperationLog;
import com.hotel.management.service.OperationLogService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/operation-logs")
public class OperationLogController {

    private final OperationLogService operationLogService;

    public OperationLogController(OperationLogService operationLogService) {
        this.operationLogService = operationLogService;
    }

    @GetMapping
    public List<OperationLog> getAllOperationLogs() {
        return operationLogService.findAllOperationLogs();
    }

    @GetMapping("/{id}")
    public ResponseEntity<OperationLog> getOperationLogById(
            @PathVariable Integer id) {

        Optional<OperationLog> operationLog =
                operationLogService.findOperationLogById(id);

        if (operationLog.isEmpty()) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(operationLog.get());
    }
}