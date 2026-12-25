package com.mycompany.eshop.job;

import com.mycompany.eshop.service.OrderService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class OrderStatusJob {

    private static final Logger LOG = LoggerFactory.getLogger(OrderStatusJob.class);

    private static final long EVERY_TWO_MINUTES = 120_000L;

    private final OrderService orderService;

    OrderStatusJob(OrderService orderService) {
        this.orderService = orderService;
    }

    @Scheduled(fixedRate = EVERY_TWO_MINUTES)
    public void markPendingOrdersAvailable() {
        try {
            orderService.markPendingOrdersAvailable();
        } catch (Exception e) {
            LOG.error("Failed to mark pending orders as available", e);
        }
    }
}
