package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.dto.OrderStatusDTO;
import com.mycompany.eshop.repository.OrderStatusRepository;
import com.mycompany.eshop.service.OrderStatusService;
import com.mycompany.eshop.service.mapper.OrderStatusMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class OrderStatusServiceImpl implements OrderStatusService {

    private final OrderStatusRepository orderStatusRepository;
    private final OrderStatusMapper orderStatusMapper;

    OrderStatusServiceImpl(OrderStatusRepository orderStatusRepository, OrderStatusMapper orderStatusMapper) {
        this.orderStatusRepository = orderStatusRepository;
        this.orderStatusMapper = orderStatusMapper;
    }

    @Override
    public List<OrderStatusDTO> getAllOrderStatuses() {
        return this.orderStatusRepository.findAll().stream().map(orderStatusMapper::toDto).collect(Collectors.toList());
    }
}
