package com.hotel.management.repository;

import com.hotel.management.entity.Stay;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StayRepository extends JpaRepository<Stay, Integer> {

    boolean existsByReservationId(Integer reservationId);

}