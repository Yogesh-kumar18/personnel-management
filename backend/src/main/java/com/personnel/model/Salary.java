package com.personnel.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "salaries")
public class Salary {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "salary_month", nullable = false)
    private String month;

    @Column(name = "basic_pay")
    private Double basicPay;

    @Column(name = "allowances")
    private Double allowances;

    @Column(name = "deductions")
    private Double deductions;

    @Column(name = "net_pay")
    private Double netPay;

    @Column(name = "pdf_url")
    private String pdfUrl;

    @Column(name = "created_at")
    private LocalDateTime createdAt = LocalDateTime.now();

    public Salary() {}

    public Long getId() { return id; }
    public Long getUserId() { return userId; }
    public String getMonth() { return month; }
    public Double getBasicPay() { return basicPay; }
    public Double getAllowances() { return allowances; }
    public Double getDeductions() { return deductions; }
    public Double getNetPay() { return netPay; }
    public String getPdfUrl() { return pdfUrl; }
    public LocalDateTime getCreatedAt() { return createdAt; }

    public void setId(Long id) { this.id = id; }
    public void setUserId(Long userId) { this.userId = userId; }
    public void setMonth(String month) { this.month = month; }
    public void setBasicPay(Double basicPay) { this.basicPay = basicPay; }
    public void setAllowances(Double allowances) { this.allowances = allowances; }
    public void setDeductions(Double deductions) { this.deductions = deductions; }
    public void setNetPay(Double netPay) { this.netPay = netPay; }
    public void setPdfUrl(String pdfUrl) { this.pdfUrl = pdfUrl; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public static Builder builder() { return new Builder(); }
    public static class Builder {
        private final Salary s = new Salary();
        public Builder userId(Long v) { s.userId = v; return this; }
        public Builder month(String v) { s.month = v; return this; }
        public Builder basicPay(Double v) { s.basicPay = v; return this; }
        public Builder allowances(Double v) { s.allowances = v; return this; }
        public Builder deductions(Double v) { s.deductions = v; return this; }
        public Builder netPay(Double v) { s.netPay = v; return this; }
        public Builder pdfUrl(String v) { s.pdfUrl = v; return this; }
        public Builder createdAt(LocalDateTime v) { s.createdAt = v; return this; }
        public Salary build() { return s; }
    }
}
