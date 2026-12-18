package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.domain.Order;
import com.mycompany.eshop.dto.OrderDetailDTO;
import com.mycompany.eshop.dto.OrderItemDetailDTO;
import com.mycompany.eshop.repository.OrderItemRepository;
import com.mycompany.eshop.repository.OrderRepository;
import com.mycompany.eshop.service.OrderService;
import com.mycompany.eshop.service.UserService;
import com.mycompany.eshop.service.mapper.OrderItemMapper;
import com.mycompany.eshop.service.mapper.OrderMapper;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional(readOnly = true)
public class OrderServiceImpl implements OrderService {

    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final OrderMapper orderMapper;
    private final OrderItemMapper orderItemMapper;
    private final UserService userService;

    OrderServiceImpl(OrderRepository orderRepository, OrderItemRepository orderItemRepository, OrderMapper orderMapper,
                     OrderItemMapper orderItemMapper, UserService userService) {
        this.orderRepository = orderRepository;
        this.orderItemRepository = orderItemRepository;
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
}
