package com.aeye4safety.repository;

import com.aeye4safety.model.Ingredient;
import com.aeye4safety.model.RiskLevel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface IngredientRepository extends JpaRepository<Ingredient, Long> {
    Optional<Ingredient> findByNameIgnoreCase(String name);

    boolean existsByNameIgnoreCase(String name);

    @Query("SELECT i FROM Ingredient i WHERE i.riskLevel = :risk AND i.allergen = :allergen ORDER BY i.name")
    List<Ingredient> findByRiskLevelAndAllergen(@Param("risk") RiskLevel risk, @Param("allergen") boolean allergen);

    @Query("SELECT i.category, COUNT(i) FROM Ingredient i GROUP BY i.category ORDER BY COUNT(i) DESC")
    List<Object[]> countByCategory();
}
