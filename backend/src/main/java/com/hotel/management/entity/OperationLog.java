package com.hotel.management.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import java.time.LocalDateTime;

@Entity
@Table(name = "islem_log")
public class OperationLog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Islem_log_ID")
    private Integer id;

    @Column(name = "Islem_log_tablo_adi", nullable = false, length = 50)
    private String tableName;

    @Column(name = "Islem_log_kayit_ID", nullable = false)
    private Integer recordId;

    @Column(name = "Islem_log_islem_turu", nullable = false, length = 20)
    private String operationType;

    @Column(name = "Islem_log_islem_zamani", nullable = false)
    private LocalDateTime operationTime;

    @Column(name = "Islem_log_eski_veri", columnDefinition = "TEXT")
    private String oldData;

    @Column(name = "Islem_log_yeni_veri", columnDefinition = "TEXT")
    private String newData;

    protected OperationLog() {
    }

    public Integer getId() {
        return id;
    }

    public String getTableName() {
        return tableName;
    }

    public Integer getRecordId() {
        return recordId;
    }

    public String getOperationType() {
        return operationType;
    }

    public LocalDateTime getOperationTime() {
        return operationTime;
    }

    public String getOldData() {
        return oldData;
    }

    public String getNewData() {
        return newData;
    }
}