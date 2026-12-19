package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.BrandCodeDTO;
import com.mycompany.eshop.repository.BrandRepository;
import com.mycompany.eshop.security.PublicEndpoint;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.http.MediaType;
import java.util.List;

@PublicEndpoint
@RestController
@RequestMapping("/api/brands")
public class BrandResource {

    private final BrandRepository brandRepository;

    BrandResource(BrandRepository brandRepository) {
        this.brandRepository = brandRepository;
    }

    @GetMapping(value ="/codes", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<List<BrandCodeDTO>> getBrandsCodes() {
        return ResponseEntity.ok(brandRepository.findAllBy());
    }
}
