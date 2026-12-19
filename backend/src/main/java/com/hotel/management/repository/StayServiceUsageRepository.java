package com.hotel.management.repository;

import com.hotel.management.entity.StayServiceUsage;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface StayServiceUsageRepository extends JpaRepository<StayServiceUsage, Integer> {

    List<StayServiceUsage> findByStayId(Integer stayId);
}