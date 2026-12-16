package com.mycompany.eshop.job;

import com.mycompany.eshop.service.CartService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class PastCartJob {

    private static final Logger LOG = LoggerFactory.getLogger(PastCartJob.class);

    private static final long EACH_MINUTE = 60_000L;

    private final CartService cartService;

    PastCartJob(CartService cartService) {
        this.cartService = cartService;
    }

    @Scheduled(fixedRate = EACH_MINUTE)
    public void removePastCarts() {
        try {
            cartService.removePastCarts();
        } catch (Exception e) {
            LOG.error("Failed to remove past carts", e);
        }
    }
}
