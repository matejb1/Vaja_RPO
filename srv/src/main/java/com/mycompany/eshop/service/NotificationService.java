package com.mycompany.eshop.service;

import com.mycompany.eshop.dto.NotificationDTO;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface NotificationService {
    Page<NotificationDTO> getNotificationsForShop(Long shopId, Pageable pageable);
}
