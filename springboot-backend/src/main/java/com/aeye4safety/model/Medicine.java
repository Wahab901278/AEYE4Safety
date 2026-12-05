package com.aeye4safety.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "medicines")
public class Medicine {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, length = 200)
    private String name;

    @Column(name = "therapeutic_class", length = 120)
    private String therapeuticClass;

    @Column(name = "action_class", length = 200)
    private String actionClass;

    @Column(length = 500)
    private String uses;

    @Column(name = "side_effects", columnDefinition = "TEXT")
    private String sideEffects;

    @Column(columnDefinition = "TEXT")
    private String substitutes;

    @Column(name = "habit_forming", nullable = false)
    private boolean habitForming;

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getTherapeuticClass() { return therapeuticClass; }
    public void setTherapeuticClass(String therapeuticClass) { this.therapeuticClass = therapeuticClass; }
    public String getActionClass() { return actionClass; }
    public void setActionClass(String actionClass) { this.actionClass = actionClass; }
    public String getUses() { return uses; }
    public void setUses(String uses) { this.uses = uses; }
    public String getSideEffects() { return sideEffects; }
    public void setSideEffects(String sideEffects) { this.sideEffects = sideEffects; }
    public String getSubstitutes() { return substitutes; }
    public void setSubstitutes(String substitutes) { this.substitutes = substitutes; }
    public boolean isHabitForming() { return habitForming; }
    public void setHabitForming(boolean habitForming) { this.habitForming = habitForming; }
}
