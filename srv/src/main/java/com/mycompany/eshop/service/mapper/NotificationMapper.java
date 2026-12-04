package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Notification;
import com.mycompany.eshop.dto.NotificationDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface NotificationMapper {
    @Mapping(target = "shopId", source = "shop.id")
    NotificationDTO toDto(Notification entity);

    @Mapping(target = "shop", ignore = true)
    Notification toEntity(NotificationDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(NotificationDTO dto, @MappingTarget Notification entity);
}
