package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.OrderDetailDTO;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface OrderService {
    Page<OrderDetailDTO> getMyOrders(Pageable pageable);

    void markPendingOrdersAvailable();
}
