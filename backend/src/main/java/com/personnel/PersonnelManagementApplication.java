package com.personnel;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
public class PersonnelManagementApplication {
    public static void main(String[] args) {
        // Print Java version to help debug environment issues
        System.out.println("=== Java version: " + System.getProperty("java.version") + " ===");
        System.out.println("=== Starting Personnel Management System ===");
        SpringApplication.run(PersonnelManagementApplication.class, args);
    }
}
