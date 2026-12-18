package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Order;
import com.mycompany.eshop.dto.OrderDTO;
import com.mycompany.eshop.dto.OrderDetailDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface OrderMapper {
    @Mapping(target = "statusId", source = "status.id")
    @Mapping(target = "userId", source = "user.id")
    @Mapping(target = "cartId", source = "cart.id")
    OrderDTO toDto(Order entity);

    @InheritConfiguration(name = "toDto")
    @Mapping(target = "items", ignore = true)
    OrderDetailDTO toDetailDto(Order entity);

    @Mapping(target = "status", ignore = true)
    @Mapping(target = "user", ignore = true)
    @Mapping(target = "cart", ignore = true)
    Order toEntity(OrderDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(OrderDTO dto, @MappingTarget Order entity);
}
