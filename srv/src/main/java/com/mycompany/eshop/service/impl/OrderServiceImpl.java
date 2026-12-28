package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.config.Constants;
import com.mycompany.eshop.domain.Order;
import com.mycompany.eshop.domain.OrderStatus;
import com.mycompany.eshop.dto.OrderDetailDTO;
import com.mycompany.eshop.dto.OrderItemDetailDTO;
import com.mycompany.eshop.exception.BusinessErrorCode;
import com.mycompany.eshop.exception.RuleViolationException;
import com.mycompany.eshop.repository.OrderItemRepository;
import com.mycompany.eshop.repository.OrderRepository;
import com.mycompany.eshop.repository.OrderStatusRepository;
import com.mycompany.eshop.service.OrderService;
import com.mycompany.eshop.service.UserService;
import com.mycompany.eshop.service.mapper.OrderItemMapper;
import com.mycompany.eshop.service.mapper.OrderMapper;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class OrderServiceImpl implements OrderService {

    private static final Logger LOG = LoggerFactory.getLogger(OrderServiceImpl.class);

    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final OrderStatusRepository orderStatusRepository;
    private final OrderMapper orderMapper;
    private final OrderItemMapper orderItemMapper;
    private final UserService userService;

    OrderServiceImpl(OrderRepository orderRepository, OrderItemRepository orderItemRepository,
                     OrderStatusRepository orderStatusRepository, OrderMapper orderMapper,
                     OrderItemMapper orderItemMapper, UserService userService) {
        this.orderRepository = orderRepository;
        this.orderItemRepository = orderItemRepository;
        this.orderStatusRepository = orderStatusRepository;
        this.orderMapper = orderMapper;
        this.orderItemMapper = orderItemMapper;
        this.userService = userService;
    }

    @Override
    public Page<OrderDetailDTO> getMyOrders(Pageable pageable) {
        Long userId = userService.getCurrentUser().getId();
        Page<Order> orders = orderRepository.findByUser_IdOrderByCreatedDateDesc(userId, pageable);

        Map<Long, List<OrderItemDetailDTO>> itemsByOrder = orderItemRepository
            .findByOrder_IdIn(orders.map(Order::getId).toList()).stream()
            .collect(Collectors.groupingBy(orderItem -> orderItem.getOrder().getId(),
                Collectors.mapping(orderItemMapper::toDetailDto, Collectors.toList())));

        return orders.map(order -> {
            OrderDetailDTO dto = orderMapper.toDetailDto(order);
            dto.setItems(itemsByOrder.getOrDefault(order.getId(), List.of()));
            return dto;
        });
    }

    @Override
    @Transactional
    public void markPendingOrdersAvailable() {
        List<Order> pendingOrders = orderRepository.findByStatus_Code(Constants.ORDER_STATUS_PENDING);
        if (pendingOrders.isEmpty()) {
            return;
        }

        OrderStatus available = orderStatusRepository.findByCode(Constants.ORDER_STATUS_AVAILABLE)
            .orElseThrow(() -> new RuleViolationException(BusinessErrorCode.ORDER_STATUS_NOT_EXISTS, Constants.ORDER_STATUS_AVAILABLE));

        // prek entitet (ne bulk UPDATE), da se posodobita LAST_MODIFIED_DATE/BY
        pendingOrders.forEach(order -> order.setStatus(available));
        orderRepository.saveAll(pendingOrders);
        LOG.debug("Marked {} orders as available", pendingOrders.size());
    }
}
