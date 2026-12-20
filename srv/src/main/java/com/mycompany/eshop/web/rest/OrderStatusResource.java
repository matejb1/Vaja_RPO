package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.OrderStatusDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.OrderStatusService;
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
@RequestMapping("/api/order-status")
public class OrderStatusResource {

    private final OrderStatusService orderStatusService;

    OrderStatusResource(OrderStatusService orderStatusService) {
        this.orderStatusService = orderStatusService;
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Get all order statuses", content = {
        @Content(array = @ArraySchema(schema= @Schema(implementation = OrderStatusDTO.class, description = "List of all order statuses")),
        mediaType = MediaType.APPLICATION_JSON_VALUE)
    })
    public ResponseEntity<List<OrderStatusDTO>> getAllOrderStatus() {
        return ResponseEntity.ok(this.orderStatusService.getAllOrderStatuses());
    }
}
