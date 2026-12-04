package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.security.PublicEndpoint;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Endpoint, ki ga frontend pokliče prvega ob zagonu, izključno zato,
 * da {@link com.mycompany.eshop.web.filter.SessionKeyFilter} nastavi cookie session_key.
 */
@PublicEndpoint
@RestController
@RequestMapping("/api/session")
public class SessionResource {

    @GetMapping
    @ApiResponse(responseCode = "204", description = "Session key cookie is set (if not already present)")
    public ResponseEntity<Void> initSession() {
        return ResponseEntity.noContent().build();
    }
}
