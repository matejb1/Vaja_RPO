package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.dto.NotificationDTO;
import com.mycompany.eshop.exception.BusinessErrorCode;
import com.mycompany.eshop.exception.RuleViolationException;
import com.mycompany.eshop.repository.NotificationRepository;
import com.mycompany.eshop.repository.ShopRepository;
import com.mycompany.eshop.service.NotificationService;
import com.mycompany.eshop.service.mapper.NotificationMapper;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Page;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.stereotype.Service;

@Service
@Transactional
public class NotificationServiceImpl implements NotificationService {
    private final NotificationRepository notificationRepository;
    private final ShopRepository shopRepository;
    private final NotificationMapper notificationMapper;

    NotificationServiceImpl(
        NotificationRepository notificationRepository,
        ShopRepository shopRepository,
        NotificationMapper notificationMapper
    ) {
        this.notificationRepository = notificationRepository;
        this.shopRepository = shopRepository;
        this.notificationMapper = notificationMapper;
    }

    @Override
    @Transactional(readOnly = true)
    public Page<NotificationDTO> getNotificationsForShop(Long shopId, Pageable pageable) {
        if (!shopRepository.existsById(shopId)) {
            throw new RuleViolationException(BusinessErrorCode.SHOP_NOT_EXISTS, Long.toString(shopId));
        }
        return notificationRepository.findByShopId(shopId, pageable).map(notificationMapper::toDto);
    }
}
