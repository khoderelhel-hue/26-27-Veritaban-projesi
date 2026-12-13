package com.hotel.management.repository;

import com.hotel.management.entity.Guest;
import org.springframework.data.jpa.repository.JpaRepository;

public interface GuestRepository extends JpaRepository<Guest, Integer>{
    boolean existsByIdentityNumber(String identityNumber);
    boolean existsByIdentityNumberAndIdNot(String identityNumber, Integer id);
}