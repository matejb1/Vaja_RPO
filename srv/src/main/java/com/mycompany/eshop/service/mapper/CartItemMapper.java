package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.CartItem;
import com.mycompany.eshop.dto.CartItemDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface CartItemMapper {
    @Mapping(target = "cartId", source = "cart.id")
    @Mapping(target = "itemId", source = "item.id")
    CartItemDTO toDto(CartItem entity);

    @Mapping(target = "cart", ignore = true)
    @Mapping(target = "item", ignore = true)
    CartItem toEntity(CartItemDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(CartItemDTO dto, @MappingTarget CartItem entity);
}
