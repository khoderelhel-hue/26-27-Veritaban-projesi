package com.hotel.management.security;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configurers.AuthorizeHttpRequestsConfigurer;
import org.springframework.security.config.annotation.web.configurers.CsrfConfigurer;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.http.HttpMethod;


@Configuration
public class SecurityConfig {

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http.csrf(this::disableCsrf);
        http.authorizeHttpRequests(this::requireAuthentication);
        http.httpBasic(Customizer.withDefaults());

        return http.build();
    }

    private void disableCsrf(CsrfConfigurer<HttpSecurity> csrf) {
        csrf.disable();
    }

    private void requireAuthentication(
            AuthorizeHttpRequestsConfigurer<HttpSecurity>.AuthorizationManagerRequestMatcherRegistry authorize) {

        authorize
                .requestMatchers(HttpMethod.POST, "/api/seasonal-prices")
                .hasAuthority("Yonetici")


                .requestMatchers(HttpMethod.PATCH, "/api/reservations/*/confirm")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET,
                        "/api/cleaning-records",
                        "/api/cleaning-records/*",
                        "/api/rooms/*/cleaning-records")
                .hasAnyAuthority("Kat Gorevlisi", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.POST, "/api/rooms/*/cleaning-records")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.PATCH,
                        "/api/cleaning-records/*/start",
                        "/api/cleaning-records/*/complete")
                .hasAnyAuthority("Kat Gorevlisi", "Yonetici")


                .requestMatchers(HttpMethod.PATCH, "/api/cleaning-records/*/cancel")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.POST,
                        "/api/rooms",
                        "/api/extra-services",
                        "/api/employees")
                .hasAuthority("Yonetici")


                .requestMatchers(HttpMethod.PUT, "/api/rooms/*")
                .hasAuthority("Yonetici")


                .requestMatchers(HttpMethod.DELETE, "/api/rooms/*")
                .hasAuthority("Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/reservations/available-rooms")
                .hasAnyAuthority("Misafir", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/reservations")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/reservations/my")
                .hasAuthority("Misafir")


                .requestMatchers(HttpMethod.GET, "/api/reservations/*")
                .hasAnyAuthority("Resepsiyon", "Yonetici")

                .requestMatchers(HttpMethod.PUT, "/api/reservations/*")
                .hasAnyAuthority("Misafir", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET,
                        "/api/stays",
                        "/api/stays/*",
                        "/api/payments",
                        "/api/payments/*",
                        "/api/stay-service-usages",
                        "/api/stay-service-usages/*",
                        "/api/stays/*/services")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.POST,
                        "/api/stays/*/check-in",
                        "/api/stays/*/services",
                        "/api/stays/*/payment")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.PATCH, "/api/stays/*/check-out")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/rooms", "/api/rooms/*")
                .hasAnyAuthority("Kat Gorevlisi", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/room-types", "/api/room-types/*")
                .hasAnyAuthority("Misafir", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/seasonal-prices", "/api/seasonal-prices/*")
                .hasAnyAuthority("Misafir", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/extra-services", "/api/extra-services/*")
                .hasAnyAuthority("Misafir", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/employees", "/api/employees/*")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET, "/api/guests", "/api/guests/*")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.POST, "/api/guests")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.PUT, "/api/guests/*")
                .hasAnyAuthority("Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.POST, "/api/user-accounts/register")
                .permitAll()


                .requestMatchers(HttpMethod.POST, "/api/user-accounts/guest-profile")
                .hasAuthority("Misafir")


                .requestMatchers(HttpMethod.POST, "/api/reservations")
                .hasAnyAuthority("Misafir", "Resepsiyon", "Yonetici")

                .requestMatchers(HttpMethod.PATCH, "/api/reservations/*/cancel")
                .hasAnyAuthority("Misafir", "Resepsiyon", "Yonetici")


                .requestMatchers(HttpMethod.GET,
                        "/api/operation-logs",
                        "/api/operation-logs/*")
                .hasAuthority("Yonetici")
                .requestMatchers(HttpMethod.GET,
                        "/",
                        "/index.html",
                        "/style.css",
                        "/app.js",
                        "/favicon.ico")
                .permitAll()

                .anyRequest().denyAll();
    }


}