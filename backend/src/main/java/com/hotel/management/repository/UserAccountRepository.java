package com.hotel.management.repository;

import com.hotel.management.entity.UserAccount;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface UserAccountRepository
        extends JpaRepository<UserAccount, Integer> {

    Optional<UserAccount> findByUsername(String username);

    boolean existsByUsername(String username);

    boolean existsByGuestId(Integer guestId);

    boolean existsByEmployeeId(Integer employeeId);
}