package com.hotel.management.security;

import com.hotel.management.entity.UserAccount;
import com.hotel.management.repository.UserAccountRepository;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Optional;

@Service
public class DatabaseUserDetailsService implements UserDetailsService {

    private final UserAccountRepository userAccountRepository;

    public DatabaseUserDetailsService(UserAccountRepository userAccountRepository) {
        this.userAccountRepository = userAccountRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String username) {
        Optional<UserAccount> result = userAccountRepository.findByUsername(username);

        if(result.isEmpty()){
            throw new UsernameNotFoundException("User not found");
        }

        UserAccount account = result.get();

        return User.withUsername(account.getUsername())
                .password(account.getPasswordHash())
                .authorities(account.getRole())
                .build();
    }
}