package com.aeye4safety.repository;

import com.aeye4safety.dto.ReportDtos.RiskyIngredientRow;
import com.aeye4safety.dto.ReportDtos.ScanHistoryRow;
import com.aeye4safety.dto.ReportDtos.ScanStatisticsRow;
import com.aeye4safety.dto.ReportDtos.TopIngredientRow;
import jakarta.persistence.EntityManager;
import jakarta.persistence.ParameterMode;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.StoredProcedureQuery;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Repository
public class StoredProcedureRepository {
    @PersistenceContext
    private EntityManager em;

    public List<ScanHistoryRow> userScanHistory(Long userId) {
        StoredProcedureQuery q = em.createStoredProcedureQuery("sp_user_scan_history")
                .registerStoredProcedureParameter("p_user_id", Long.class, ParameterMode.IN)
                .setParameter("p_user_id", userId);
        return rows(q).stream().map(r -> new ScanHistoryRow(
                toLong(r[0]), (String) r[1], (String) r[2], toInt(r[3]), (String) r[4],
                toDateTime(r[5]), toLong(r[6]), toLong(r[7]))).toList();
    }

    public List<RiskyIngredientRow> riskyIngredientsForUser(Long userId) {
        StoredProcedureQuery q = em.createStoredProcedureQuery("sp_risky_ingredients_for_user")
                .registerStoredProcedureParameter("p_user_id", Long.class, ParameterMode.IN)
                .setParameter("p_user_id", userId);
        return rows(q).stream().map(r -> new RiskyIngredientRow(
                toLong(r[0]), (String) r[1], (String) r[2], (String) r[3], (String) r[4], toLong(r[5]))).toList();
    }

    public ScanStatisticsRow scanStatistics(LocalDate from, LocalDate to) {
        StoredProcedureQuery q = em.createStoredProcedureQuery("sp_scan_statistics")
                .registerStoredProcedureParameter("p_from", LocalDate.class, ParameterMode.IN)
                .registerStoredProcedureParameter("p_to", LocalDate.class, ParameterMode.IN)
                .setParameter("p_from", from)
                .setParameter("p_to", to);
        Object[] r = rows(q).get(0);
        return new ScanStatisticsRow(from, to, toLong(r[0]), toLong(r[1]), toLong(r[2]), toLong(r[3]),
                toLong(r[4]), toLong(r[5]), toDouble(r[6]), toLong(r[7]));
    }

    public List<TopIngredientRow> topIngredients(int limit) {
        StoredProcedureQuery q = em.createStoredProcedureQuery("sp_top_ingredients")
                .registerStoredProcedureParameter("p_limit", Integer.class, ParameterMode.IN)
                .setParameter("p_limit", limit);
        return rows(q).stream().map(r -> new TopIngredientRow(
                toLong(r[0]), (String) r[1], (String) r[2], toBool(r[3]), toLong(r[4]))).toList();
    }

    @SuppressWarnings("unchecked")
    private static List<Object[]> rows(StoredProcedureQuery q) {
        return (List<Object[]>) q.getResultList();
    }

    private static Long toLong(Object o) {
        return o == null ? null : ((Number) o).longValue();
    }

    private static Integer toInt(Object o) {
        return o == null ? null : ((Number) o).intValue();
    }

    private static Double toDouble(Object o) {
        if (o == null) return null;
        return o instanceof BigDecimal bd ? bd.doubleValue() : ((Number) o).doubleValue();
    }

    private static Boolean toBool(Object o) {
        if (o == null) return null;
        return o instanceof Boolean b ? b : ((Number) o).intValue() != 0;
    }

    private static LocalDateTime toDateTime(Object o) {
        if (o == null) return null;
        if (o instanceof LocalDateTime ldt) return ldt;
        if (o instanceof Timestamp ts) return ts.toLocalDateTime();
        return LocalDateTime.parse(o.toString().replace(' ', 'T'));
    }
}
