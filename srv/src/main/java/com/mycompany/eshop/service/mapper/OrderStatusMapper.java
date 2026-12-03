package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.OrderStatus;
import com.mycompany.eshop.dto.OrderStatusDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface OrderStatusMapper {
    OrderStatusDTO toDto(OrderStatus entity);

    OrderStatus toEntity(OrderStatusDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(OrderStatusDTO dto, @MappingTarget OrderStatus entity);
}
