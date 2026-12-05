package com.aeye4safety.repository;

import com.aeye4safety.model.Medicine;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface MedicineRepository extends JpaRepository<Medicine, Long> {
    Optional<Medicine> findFirstByNameContainingIgnoreCase(String name);

    @Query("""
            SELECT m FROM Medicine m
            WHERE LOWER(m.name) LIKE LOWER(CONCAT('%', :keyword, '%'))
               OR LOWER(m.uses) LIKE LOWER(CONCAT('%', :keyword, '%'))
               OR LOWER(m.sideEffects) LIKE LOWER(CONCAT('%', :keyword, '%'))
            ORDER BY m.name
            """)
    Page<Medicine> searchByNameOrSideEffect(@Param("keyword") String keyword, Pageable pageable);
}
