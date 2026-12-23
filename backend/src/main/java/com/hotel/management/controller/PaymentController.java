package com.hotel.management.controller;

import com.hotel.management.dto.CreatePaymentRequest;
import com.hotel.management.entity.Payment;
import com.hotel.management.service.PaymentService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
public class PaymentController {

    private final PaymentService paymentService;

    public PaymentController(PaymentService paymentService) {
        this.paymentService = paymentService;
    }

    @GetMapping("/api/payments")
    public List<Payment> getAllPayments() {
        return paymentService.findAllPayments();
    }

    @GetMapping("/api/payments/{id}")
    public ResponseEntity<Payment> getPaymentById(@PathVariable Integer id){

        Optional<Payment> payment = paymentService.findPaymentById(id);

        if(payment.isEmpty()){
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(payment.get());
    }

    @PostMapping("/api/stays/{stayId}/payment")
    public ResponseEntity<Payment> createPayment(
            @PathVariable Integer stayId,
            @Valid @RequestBody CreatePaymentRequest request) {

        Payment payment = paymentService.createPayment(request.getPaymentMethod(), stayId);

        return ResponseEntity.status(HttpStatus.CREATED).body(payment);
    }

}