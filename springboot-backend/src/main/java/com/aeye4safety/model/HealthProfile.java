package com.aeye4safety.model;

import jakarta.persistence.Column;
import jakarta.persistence.Convert;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.PreUpdate;
import jakarta.persistence.Table;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "health_profiles")
public class HealthProfile {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "user_id", nullable = false, unique = true)
    private User user;

    private Integer age;

    @Column(length = 10)
    private String gender;

    private Double weight;

    private Double height;

    @Convert(converter = StringListConverter.class)
    @Column(columnDefinition = "TEXT")
    private List<String> allergies = new ArrayList<>();

    @Convert(converter = StringListConverter.class)
    @Column(name = "medical_conditions", columnDefinition = "TEXT")
    private List<String> medicalConditions = new ArrayList<>();

    @Convert(converter = StringListConverter.class)
    @Column(columnDefinition = "TEXT")
    private List<String> medications = new ArrayList<>();

    @Convert(converter = StringListConverter.class)
    @Column(name = "dietary_restrictions", columnDefinition = "TEXT")
    private List<String> dietaryRestrictions = new ArrayList<>();

    @Convert(converter = StringListConverter.class)
    @Column(name = "health_goals", columnDefinition = "TEXT")
    private List<String> healthGoals = new ArrayList<>();

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    @PrePersist
    @PreUpdate
    void touch() {
        updatedAt = LocalDateTime.now();
    }

    public Double getBmi() {
        if (weight == null || height == null || height <= 0) {
            return null;
        }
        double m = height / 100.0;
        return Math.round(weight / (m * m) * 10.0) / 10.0;
    }

    public String toPromptText() {
        List<String> parts = new ArrayList<>();
        if (age != null) parts.add("Age: " + age);
        if (gender != null && !gender.isBlank()) parts.add("Gender: " + gender);
        if (getBmi() != null) parts.add("BMI: " + getBmi());
        if (!medicalConditions.isEmpty()) parts.add("Medical conditions: " + String.join(", ", medicalConditions));
        if (!allergies.isEmpty()) parts.add("Allergies: " + String.join(", ", allergies));
        if (!medications.isEmpty()) parts.add("Current medications: " + String.join(", ", medications));
        if (!dietaryRestrictions.isEmpty()) parts.add("Dietary restrictions: " + String.join(", ", dietaryRestrictions));
        if (!healthGoals.isEmpty()) parts.add("Health goals: " + String.join(", ", healthGoals));
        return parts.isEmpty() ? null : String.join("; ", parts);
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
    public Integer getAge() { return age; }
    public void setAge(Integer age) { this.age = age; }
    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }
    public Double getWeight() { return weight; }
    public void setWeight(Double weight) { this.weight = weight; }
    public Double getHeight() { return height; }
    public void setHeight(Double height) { this.height = height; }
    public List<String> getAllergies() { return allergies; }
    public void setAllergies(List<String> allergies) { this.allergies = nonNull(allergies); }
    public List<String> getMedicalConditions() { return medicalConditions; }
    public void setMedicalConditions(List<String> v) { this.medicalConditions = nonNull(v); }
    public List<String> getMedications() { return medications; }
    public void setMedications(List<String> v) { this.medications = nonNull(v); }
    public List<String> getDietaryRestrictions() { return dietaryRestrictions; }
    public void setDietaryRestrictions(List<String> v) { this.dietaryRestrictions = nonNull(v); }
    public List<String> getHealthGoals() { return healthGoals; }
    public void setHealthGoals(List<String> v) { this.healthGoals = nonNull(v); }
    public LocalDateTime getUpdatedAt() { return updatedAt; }

    private static List<String> nonNull(List<String> v) {
        return v == null ? new ArrayList<>() : new ArrayList<>(v);
    }
}
