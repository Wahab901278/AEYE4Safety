package com.aeye4safety.repository;

import com.aeye4safety.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByUsername(String username);

    boolean existsByUsername(String username);

    boolean existsByEmail(String email);

    Optional<User> findByEmail(String email);

    @Query("SELECT u FROM User u WHERE u.username = :login OR u.email = :login")
    Optional<User> findByUsernameOrEmail(@Param("login") String login);

    @Query(value = """
            SELECT u.* FROM users u
            JOIN health_profiles hp ON hp.user_id = u.id
            WHERE LOWER(hp.allergies) LIKE LOWER(CONCAT('%', :allergen, '%'))
            ORDER BY u.username
            """, nativeQuery = true)
    List<User> findUsersWithAllergy(@Param("allergen") String allergen);
}
