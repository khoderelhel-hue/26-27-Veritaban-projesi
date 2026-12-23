package com.hotel.management.service;

import com.hotel.management.entity.Employee;
import com.hotel.management.repository.EmployeeRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class EmployeeService {

    private final EmployeeRepository employeeRepository;

    public EmployeeService(EmployeeRepository employeeRepository) {
        this.employeeRepository = employeeRepository;
    }

    public List<Employee> findAllEmployees() {
        return employeeRepository.findAll();
    }

    public Optional<Employee> findEmployeeById(Integer id) {
        return employeeRepository.findById(id);
    }

    @Transactional
    public Employee createEmployee(
            String firstName,
            String lastName,
            String jobTitle,
            LocalDate hireDate) {

        Employee employee = new Employee(firstName, lastName, jobTitle, hireDate);

        return employeeRepository.save(employee);
    }


}