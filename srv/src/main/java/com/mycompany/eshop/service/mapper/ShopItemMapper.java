package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.ShopItem;
import com.mycompany.eshop.dto.ShopItemDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface ShopItemMapper {
    @Mapping(target = "shopId", source = "shop.id")
    @Mapping(target = "itemId", source = "item.id")
    ShopItemDTO toDto(ShopItem entity);

    @Mapping(target = "shop", ignore = true)
    @Mapping(target = "item", ignore = true)
    ShopItem toEntity(ShopItemDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(ShopItemDTO dto, @MappingTarget ShopItem entity);
}
