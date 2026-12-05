package com.aeye4safety.repository;

import com.aeye4safety.model.Scan;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface ScanRepository extends JpaRepository<Scan, Long> {
    Page<Scan> findByUserIdOrderByCreatedAtDesc(Long userId, Pageable pageable);

    @Query("""
            SELECT s FROM Scan s
            WHERE s.user.id = :userId AND s.safetyScore IS NOT NULL AND s.safetyScore < :maxScore
            ORDER BY s.safetyScore ASC, s.createdAt DESC
            """)
    List<Scan> findUnsafeScansForUser(@Param("userId") Long userId, @Param("maxScore") int maxScore);
}
