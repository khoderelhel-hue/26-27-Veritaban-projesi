package com.hotel.management.service;

import com.hotel.management.entity.*;
import com.hotel.management.repository.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;

@Service
public class PaymentService {

    private final PaymentRepository paymentRepository;
    private final StayRepository stayRepository;
    private final ReservationRepository reservationRepository;
    private final RoomRepository roomRepository;
    private final SeasonalPriceRepository seasonalPriceRepository;
    private final StayServiceUsageRepository usageRepository;
    private final ExtraServiceRepository extraServiceRepository;

    public PaymentService(
            PaymentRepository paymentRepository,
            StayRepository stayRepository,
            ReservationRepository reservationRepository,
            RoomRepository roomRepository,
            SeasonalPriceRepository seasonalPriceRepository,
            StayServiceUsageRepository usageRepository,
            ExtraServiceRepository extraServiceRepository) {
        this.paymentRepository = paymentRepository;
        this.stayRepository = stayRepository;
        this.reservationRepository = reservationRepository;
        this.roomRepository = roomRepository;
        this.seasonalPriceRepository = seasonalPriceRepository;
        this.usageRepository = usageRepository;
        this.extraServiceRepository = extraServiceRepository;
    }

    public List<Payment> findAllPayments() {
        return paymentRepository.findAll();
    }

    public Optional<Payment> findPaymentById(Integer id) {
        return paymentRepository.findById(id);
    }

    @Transactional
    public Payment createPayment(String paymentMethod, Integer stayId) {

        if(paymentMethod == null || paymentMethod.isBlank() || paymentMethod.length() > 30){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Payment method is invalid");
        }

        Optional<Stay> stayResult = stayRepository.findById(stayId);
        if(stayResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Stay not found");
        }

        Stay stay = stayResult.get();

        if(stay.getActualCheckOut() == null){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Payment can only be recorded after checkout");
        }

        if(!stay.getActualCheckOut().isAfter(stay.getActualCheckIn())){
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Checkout must be after check-in");
        }

        if(paymentRepository.existsByStayId(stayId)){
            throw new ResponseStatusException(HttpStatus.CONFLICT, "This stay already has a payment");
        }

        BigDecimal amount = calculateTotal(stay);

        Payment payment = new Payment(amount, paymentMethod, LocalDate.now(), stayId);

        return paymentRepository.save(payment);
    }

    private BigDecimal calculateTotal(Stay stay) {

        Optional<Reservation> reservationResult = reservationRepository.findById(stay.getReservationId());

        if(reservationResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Reservation not found");
        }

        Reservation reservation = reservationResult.get();

        Optional<Room> roomResult = roomRepository.findById(reservation.getRoomId());

        if(roomResult.isEmpty()){
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Room not found");
        }

        Integer roomTypeId = roomResult.get().getRoomTypeId();

        BigDecimal roomAmount = calculateRoomAmount(stay, roomTypeId);
        BigDecimal servicesAmount = calculateServicesAmount(stay.getId());

        return roomAmount.add(servicesAmount);
    }

    private BigDecimal calculateRoomAmount(Stay stay, Integer roomTypeId) {
        LocalDate checkInDate = stay.getActualCheckIn().toLocalDate();
        LocalDate checkOutDate = stay.getActualCheckOut().toLocalDate();

        long nightCount = ChronoUnit.DAYS.between(checkInDate, checkOutDate);

        if (nightCount == 0){
            nightCount = 1;
        }

        BigDecimal roomAmount = BigDecimal.ZERO;

        for(long day = 0; day < nightCount; day++){

            LocalDate nightDate = checkInDate.plusDays(day);

            List<SeasonalPrice> prices =
                    seasonalPriceRepository
                            .findByRoomTypeIdAndStartDateLessThanEqualAndEndDateGreaterThanEqual(
                                    roomTypeId, nightDate, nightDate);

            if(prices.isEmpty()){
                throw new ResponseStatusException(HttpStatus.CONFLICT, "No seasonal price found for " + nightDate);
            }

            if(prices.size() > 1){
                throw new ResponseStatusException(
                        HttpStatus.CONFLICT, "Multiple seasonal prices found for " + nightDate);
            }

            roomAmount = roomAmount.add(prices.get(0).getNightlyRate());
        }

        return roomAmount;
    }

    private BigDecimal calculateServicesAmount(Integer stayId) {

        List<StayServiceUsage> usages = usageRepository.findByStayId(stayId);
        BigDecimal servicesAmount = BigDecimal.ZERO;

        for(StayServiceUsage usage : usages){
            Optional<ExtraService> extraServiceResult = extraServiceRepository.findById(usage.getExtraServiceId());

            if(extraServiceResult.isEmpty()){
                throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Extra service not found");
            }

            BigDecimal lineAmount = extraServiceResult.get()
                    .getUnitPrice()
                    .multiply(BigDecimal.valueOf(usage.getQuantity()));

            servicesAmount = servicesAmount.add(lineAmount);
        }

        return servicesAmount;
    }
}