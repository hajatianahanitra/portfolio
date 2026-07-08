package com.portfolio;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.event.EventListener;

@SpringBootApplication
public class PortfolioApplication {

    public static void main(String[] args) {
        SpringApplication.run(PortfolioApplication.class, args);
    }

    @EventListener(ApplicationReadyEvent.class)
    public void onStartup() {
        System.out.println("=======================================================");
        System.out.println(" Portfolio API démarrée : http://localhost:8080/api");
        System.out.println(" Console H2 (dev)       : http://localhost:8080/h2-console");
        System.out.println("=======================================================");
    }
}
