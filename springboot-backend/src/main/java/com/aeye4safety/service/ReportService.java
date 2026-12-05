package com.aeye4safety.service;

import com.aeye4safety.dto.ReportDtos.RiskyIngredientRow;
import com.aeye4safety.dto.ReportDtos.ScanHistoryRow;
import com.aeye4safety.dto.ReportDtos.ScanStatisticsRow;
import com.aeye4safety.dto.ReportDtos.TopIngredientRow;
import com.aeye4safety.exception.BadRequestException;
import com.aeye4safety.exception.ResourceNotFoundException;
import com.aeye4safety.repository.StoredProcedureRepository;
import com.aeye4safety.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
public class ReportService {
    private final StoredProcedureRepository procedures;
    private final UserRepository userRepository;

    public ReportService(StoredProcedureRepository procedures, UserRepository userRepository) {
        this.procedures = procedures;
        this.userRepository = userRepository;
    }

    @Transactional
    public List<ScanHistoryRow> userScanHistory(Long userId) {
        requireUser(userId);
        return procedures.userScanHistory(userId);
    }

    @Transactional
    public List<RiskyIngredientRow> riskyIngredientsForUser(Long userId) {
        requireUser(userId);
        return procedures.riskyIngredientsForUser(userId);
    }

    @Transactional
    public ScanStatisticsRow scanStatistics(LocalDate from, LocalDate to) {
        LocalDate f = from == null ? LocalDate.now().minusDays(30) : from;
        LocalDate t = to == null ? LocalDate.now() : to;
        if (f.isAfter(t)) throw new BadRequestException("'from' must be before 'to'");
        return procedures.scanStatistics(f, t);
    }

    @Transactional
    public List<TopIngredientRow> topIngredients(int limit) {
        if (limit < 1 || limit > 100) throw new BadRequestException("limit must be between 1 and 100");
        return procedures.topIngredients(limit);
    }

    private void requireUser(Long userId) {
        if (!userRepository.existsById(userId)) throw new ResourceNotFoundException("User", userId);
    }
}
