package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.OrderDetailDTO;
import com.mycompany.eshop.service.OrderService;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.data.web.PagedModel;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/orders")
public class OrderResource {

    private final OrderService orderService;

    OrderResource(OrderService orderService) {
        this.orderService = orderService;
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Pretekla naročila prijavljenega uporabnika s postavkami")
    public PagedModel<OrderDetailDTO> getMyOrders(@ParameterObject @PageableDefault(size = 20) Pageable pageable) {
        return new PagedModel<>(orderService.getMyOrders(pageable));
    }
}
