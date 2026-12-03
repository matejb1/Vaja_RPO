package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.OrderStatusDTO;

import java.util.List;

public interface OrderStatusService {
    List<OrderStatusDTO> getAllOrderStatuses();
}
