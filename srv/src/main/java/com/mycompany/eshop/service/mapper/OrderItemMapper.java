package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.OrderItem;
import com.mycompany.eshop.dto.OrderItemDTO;
import com.mycompany.eshop.dto.OrderItemDetailDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface OrderItemMapper {
    @Mapping(target = "orderId", source = "order.id")
    @Mapping(target = "itemId", source = "item.id")
    OrderItemDTO toDto(OrderItem entity);

    @InheritConfiguration(name = "toDto")
    @Mapping(target = "title", source = "item.title")
    @Mapping(target = "image", source = "item.image")
    OrderItemDetailDTO toDetailDto(OrderItem entity);

    @Mapping(target = "order", ignore = true)
    @Mapping(target = "item", ignore = true)
    OrderItem toEntity(OrderItemDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(OrderItemDTO dto, @MappingTarget OrderItem entity);
}
