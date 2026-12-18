package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.dto.SupplierDTO;
import com.mycompany.eshop.repository.SupplierRepository;
import com.mycompany.eshop.service.SupplierService;
import com.mycompany.eshop.service.mapper.SupplierMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class SupplierServiceImpl implements SupplierService {

    private final SupplierRepository supplierRepository;
    private final SupplierMapper supplierMapper;

    SupplierServiceImpl(SupplierRepository supplierRepository, SupplierMapper supplierMapper) {
        this.supplierRepository = supplierRepository;
        this.supplierMapper = supplierMapper;
    }

    @Override
    public List<SupplierDTO> getAllSuppliers() {
        return this.supplierRepository.findAll().stream().map(supplierMapper::toDto).collect(Collectors.toList());
    }
}
