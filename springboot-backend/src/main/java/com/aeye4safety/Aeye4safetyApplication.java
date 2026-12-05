package com.aeye4safety;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.ConfigurationPropertiesScan;

@SpringBootApplication
@ConfigurationPropertiesScan
public class Aeye4safetyApplication {
    public static void main(String[] args) {
        SpringApplication.run(Aeye4safetyApplication.class, args);
    }
}
