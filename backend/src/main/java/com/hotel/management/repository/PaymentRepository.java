package com.hotel.management.repository;

import com.hotel.management.entity.Payment;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PaymentRepository extends JpaRepository<Payment, Integer> {

    boolean existsByStayId(Integer stayId);
}