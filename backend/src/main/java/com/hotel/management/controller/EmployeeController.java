package com.hotel.management.controller;

import com.hotel.management.dto.CreateEmployeeRequest;
import com.hotel.management.entity.Employee;
import com.hotel.management.service.EmployeeService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/employees")
public class EmployeeController {

    private final EmployeeService employeeService;

    public EmployeeController(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }

    @GetMapping
    public List<Employee> getAllEmployees() {
        return employeeService.findAllEmployees();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Employee> getEmployeeById(@PathVariable Integer id) {
        Optional<Employee> employee = employeeService.findEmployeeById(id);

        if(employee.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(employee.get());
    }

    @PostMapping
    public ResponseEntity<Employee> createEmployee(@Valid @RequestBody CreateEmployeeRequest request) {

        Employee employee = employeeService.createEmployee(
                request.getFirstName(),
                request.getLastName(),
                request.getJobTitle(),
                request.getHireDate()
        );

        return ResponseEntity.status(HttpStatus.CREATED).body(employee);
    }
}