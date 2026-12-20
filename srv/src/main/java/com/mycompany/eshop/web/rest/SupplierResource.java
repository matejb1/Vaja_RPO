package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.SupplierDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.SupplierService;
import io.swagger.v3.oas.annotations.media.ArraySchema;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@PublicEndpoint
@RestController
@RequestMapping("/api/suppliers")
public class SupplierResource {

    private final SupplierService supplierService;

    SupplierResource(SupplierService supplierService) {
        this.supplierService = supplierService;
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Get all suppliers", content = {
        @Content(array = @ArraySchema(schema = @Schema(implementation = SupplierDTO.class, description = "List of all suppliers")),
        mediaType = MediaType.APPLICATION_JSON_VALUE)
    })
    public ResponseEntity<List<SupplierDTO>> getAllSuppliers() {
        return ResponseEntity.ok(this.supplierService.getAllSuppliers());
    }
}
