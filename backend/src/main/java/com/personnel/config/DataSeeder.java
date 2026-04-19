package com.personnel.config;

import com.personnel.model.Leave;
import com.personnel.model.Salary;
import com.personnel.model.User;
import com.personnel.repository.LeaveRepository;
import com.personnel.repository.SalaryRepository;
import com.personnel.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;

@Component
public class DataSeeder implements CommandLineRunner {

    private static final Logger log = LoggerFactory.getLogger(DataSeeder.class);

    private final UserRepository userRepository;
    private final LeaveRepository leaveRepository;
    private final SalaryRepository salaryRepository;

    public DataSeeder(UserRepository userRepository,
                      LeaveRepository leaveRepository,
                      SalaryRepository salaryRepository) {
        this.userRepository = userRepository;
        this.leaveRepository = leaveRepository;
        this.salaryRepository = salaryRepository;
    }

    @Override
    public void run(String... args) {
        seedUser();
        seedLeaves();
        seedSalaries();
        log.info("========================================");
        log.info("  Mock data seeded successfully!");
        log.info("  API running at: http://localhost:8080");
        log.info("  H2 Console:     http://localhost:8080/h2-console");
        log.info("========================================");
    }

    private void seedUser() {
        if (userRepository.count() == 0) {
            User user = User.builder()
                    .name("Subedar Rajesh Kumar")
                    .forceNumber("IND-2341567")
                    .rank("Subedar")
                    .group("Alpha")
                    .armyType("Infantry")
                    .dob(LocalDate.of(1985, 3, 14))
                    .bloodGroup("B+")
                    .joiningDate(LocalDate.of(2005, 6, 1))
                    .updatePending(false)
                    .build();
            userRepository.save(user);
            log.info("User seeded: {}", user.getName());
        }
    }

    private void seedLeaves() {
        if (leaveRepository.count() == 0) {
            Long userId = 1L;
            List<Leave> leaves = Arrays.asList(
                Leave.builder().userId(userId).type("ANNUAL").balance(15)
                    .fromDate(LocalDate.of(2024, 5, 1)).toDate(LocalDate.of(2024, 5, 10))
                    .reason("Family vacation").status(Leave.LeaveStatus.APPROVED).build(),
                Leave.builder().userId(userId).type("SICK").balance(7)
                    .fromDate(LocalDate.of(2024, 7, 20)).toDate(LocalDate.of(2024, 7, 23))
                    .reason("Fever and rest").status(Leave.LeaveStatus.APPROVED).build(),
                Leave.builder().userId(userId).type("CASUAL").balance(5)
                    .fromDate(LocalDate.of(2024, 9, 12)).toDate(LocalDate.of(2024, 9, 13))
                    .reason("Personal work").status(Leave.LeaveStatus.APPROVED).build(),
                Leave.builder().userId(userId).type("EARNED").balance(20)
                    .fromDate(LocalDate.of(2024, 12, 20)).toDate(LocalDate.of(2025, 1, 5))
                    .reason("Year-end holiday").status(Leave.LeaveStatus.APPROVED).build(),
                Leave.builder().userId(userId).type("ANNUAL").balance(0)
                    .fromDate(LocalDate.of(2025, 2, 10)).toDate(LocalDate.of(2025, 2, 12))
                    .reason("Home visit").status(Leave.LeaveStatus.PENDING).build(),
                Leave.builder().userId(userId).type("SICK").balance(0)
                    .fromDate(LocalDate.of(2025, 3, 5)).toDate(LocalDate.of(2025, 3, 7))
                    .reason("Medical checkup").status(Leave.LeaveStatus.REJECTED).build()
            );
            leaveRepository.saveAll(leaves);
            log.info("Leave records seeded: {} entries", leaves.size());
        }
    }

    private void seedSalaries() {
        if (salaryRepository.count() == 0) {
            Long userId = 1L;
            String base = "http://localhost:8080/mock-pdfs/salary";
            List<Salary> salaries = Arrays.asList(
                Salary.builder().userId(userId).month("March 2025")
                    .basicPay(45000.0).allowances(12500.0).deductions(5200.0).netPay(52300.0)
                    .pdfUrl(base + "/march_2025.pdf").createdAt(LocalDateTime.of(2025,3,31,10,0)).build(),
                Salary.builder().userId(userId).month("February 2025")
                    .basicPay(45000.0).allowances(12500.0).deductions(5100.0).netPay(52400.0)
                    .pdfUrl(base + "/feb_2025.pdf").createdAt(LocalDateTime.of(2025,2,28,10,0)).build(),
                Salary.builder().userId(userId).month("January 2025")
                    .basicPay(45000.0).allowances(12500.0).deductions(5000.0).netPay(52500.0)
                    .pdfUrl(base + "/jan_2025.pdf").createdAt(LocalDateTime.of(2025,1,31,10,0)).build(),
                Salary.builder().userId(userId).month("December 2024")
                    .basicPay(43000.0).allowances(11500.0).deductions(4800.0).netPay(49700.0)
                    .pdfUrl(base + "/dec_2024.pdf").createdAt(LocalDateTime.of(2024,12,31,10,0)).build(),
                Salary.builder().userId(userId).month("November 2024")
                    .basicPay(43000.0).allowances(11500.0).deductions(4750.0).netPay(49750.0)
                    .pdfUrl(base + "/nov_2024.pdf").createdAt(LocalDateTime.of(2024,11,30,10,0)).build(),
                Salary.builder().userId(userId).month("October 2024")
                    .basicPay(43000.0).allowances(11500.0).deductions(4700.0).netPay(49800.0)
                    .pdfUrl(base + "/oct_2024.pdf").createdAt(LocalDateTime.of(2024,10,31,10,0)).build()
            );
            salaryRepository.saveAll(salaries);
            log.info("Salary records seeded: {} entries", salaries.size());
        }
    }
}
