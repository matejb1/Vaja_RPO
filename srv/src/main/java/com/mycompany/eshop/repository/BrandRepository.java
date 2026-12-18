package com.mycompany.eshop.repository;

import com.mycompany.eshop.domain.Brand;
import com.mycompany.eshop.dto.BrandCodeDTO;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BrandRepository extends JpaRepository<Brand, Long> {

    List<BrandCodeDTO> findAllBy();
}
