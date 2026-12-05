package com.aeye4safety.service;

import com.aeye4safety.dto.MedicineDtos.MedicineRequest;
import com.aeye4safety.dto.MedicineDtos.MedicineResponse;
import com.aeye4safety.dto.PageResponse;
import com.aeye4safety.exception.BadRequestException;
import com.aeye4safety.exception.ResourceNotFoundException;
import com.aeye4safety.model.Medicine;
import com.aeye4safety.repository.MedicineRepository;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Optional;

@Service
public class MedicineService {
    private final MedicineRepository repo;

    public MedicineService(MedicineRepository repo) {
        this.repo = repo;
    }

    @Transactional(readOnly = true)
    public PageResponse<MedicineResponse> findAll(Pageable pageable) {
        return PageResponse.of(repo.findAll(pageable), MedicineResponse::from);
    }

    @Transactional(readOnly = true)
    public MedicineResponse findById(Long id) {
        return MedicineResponse.from(load(id));
    }

    @Transactional
    public MedicineResponse create(MedicineRequest req) {
        Medicine m = new Medicine();
        apply(m, req);
        return MedicineResponse.from(repo.save(m));
    }

    @Transactional
    public MedicineResponse update(Long id, MedicineRequest req) {
        Medicine m = load(id);
        apply(m, req);
        return MedicineResponse.from(repo.saveAndFlush(m));
    }

    @Transactional
    public void delete(Long id) {
        repo.delete(load(id));
    }

    @Transactional(readOnly = true)
    public PageResponse<MedicineResponse> search(String keyword, Pageable pageable) {
        if (keyword == null || keyword.isBlank()) throw new BadRequestException("keyword is required");
        return PageResponse.of(repo.searchByNameOrSideEffect(keyword.trim(), pageable), MedicineResponse::from);
    }

    @Transactional(readOnly = true)
    public Optional<Medicine> findByName(String name) {
        return repo.findFirstByNameContainingIgnoreCase(name.trim());
    }

    private void apply(Medicine m, MedicineRequest req) {
        m.setName(req.name().trim());
        m.setTherapeuticClass(req.therapeuticClass());
        m.setActionClass(req.actionClass());
        m.setUses(req.uses());
        m.setSideEffects(req.sideEffects());
        m.setSubstitutes(req.substitutes());
        m.setHabitForming(Boolean.TRUE.equals(req.habitForming()));
    }

    private Medicine load(Long id) {
        return repo.findById(id).orElseThrow(() -> new ResourceNotFoundException("Medicine", id));
    }
}
