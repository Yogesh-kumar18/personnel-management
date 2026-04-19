package com.personnel.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "leaves")
public class Leave {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "leave_type", nullable = false)
    private String type;

    @Column(nullable = false)
    private Integer balance;

    @Column(name = "from_date")
    private LocalDate fromDate;

    @Column(name = "to_date")
    private LocalDate toDate;

    @Column(name = "reason")
    private String reason;

    @Column(name = "leave_status")
    @Enumerated(EnumType.STRING)
    private LeaveStatus status = LeaveStatus.APPROVED;

    public enum LeaveStatus {
        PENDING, APPROVED, REJECTED
    }

    public Leave() {}

    public Long getId() { return id; }
    public Long getUserId() { return userId; }
    public String getType() { return type; }
    public Integer getBalance() { return balance; }
    public LocalDate getFromDate() { return fromDate; }
    public LocalDate getToDate() { return toDate; }
    public String getReason() { return reason; }
    public LeaveStatus getStatus() { return status; }

    public void setId(Long id) { this.id = id; }
    public void setUserId(Long userId) { this.userId = userId; }
    public void setType(String type) { this.type = type; }
    public void setBalance(Integer balance) { this.balance = balance; }
    public void setFromDate(LocalDate fromDate) { this.fromDate = fromDate; }
    public void setToDate(LocalDate toDate) { this.toDate = toDate; }
    public void setReason(String reason) { this.reason = reason; }
    public void setStatus(LeaveStatus status) { this.status = status; }

    public static Builder builder() { return new Builder(); }
    public static class Builder {
        private final Leave l = new Leave();
        public Builder userId(Long v) { l.userId = v; return this; }
        public Builder type(String v) { l.type = v; return this; }
        public Builder balance(Integer v) { l.balance = v; return this; }
        public Builder fromDate(LocalDate v) { l.fromDate = v; return this; }
        public Builder toDate(LocalDate v) { l.toDate = v; return this; }
        public Builder reason(String v) { l.reason = v; return this; }
        public Builder status(LeaveStatus v) { l.status = v; return this; }
        public Leave build() { return l; }
    }
}
