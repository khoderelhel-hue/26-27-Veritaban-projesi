package com.hotel.management.service;

import com.hotel.management.entity.OperationLog;
import com.hotel.management.repository.OperationLogRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class OperationLogService {

    private final OperationLogRepository operationLogRepository;

    public OperationLogService(OperationLogRepository operationLogRepository) {
        this.operationLogRepository = operationLogRepository;
    }

    public List<OperationLog> findAllOperationLogs() {
        return operationLogRepository.findAllByOrderByOperationTimeDesc();
    }

    public Optional<OperationLog> findOperationLogById(Integer id) {
        return operationLogRepository.findById(id);
    }
}