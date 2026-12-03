package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Shop;
import com.mycompany.eshop.dto.ShopDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface ShopMapper {
    @Mapping(target = "addressId", source = "address.id")
    ShopDTO toDto(Shop entity);

    @Mapping(target = "address", ignore = true)
    @Mapping(target = "shopItems", ignore = true)
    @Mapping(target = "shopNotifications", ignore = true)
    Shop toEntity(ShopDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(ShopDTO dto, @MappingTarget Shop entity);
}
