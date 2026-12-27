package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Shop;
import com.mycompany.eshop.dto.ShopDTO;
import com.mycompany.eshop.dto.ShopDetailsDTO;
import org.mapstruct.*;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface ShopMapper {
    @Mapping(target = "addressId", source = "address.id")
    ShopDTO toDto(Shop entity);

    @Mapping(target = "addressId", source = "address.id")
    @Mapping(target = "streetName", source = "address.streetName")
    @Mapping(target = "streetNumber", source = "address.streetNumber")
    @Mapping(target = "postalCode", source = "address.postalCode")
    @Mapping(target = "city", source = "address.city")
    ShopDetailsDTO toDetailsDto(Shop entity);

    @Mapping(target = "address", ignore = true)
    @Mapping(target = "shopItems", ignore = true)
    @Mapping(target = "shopNotifications", ignore = true)
    Shop toEntity(ShopDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(ShopDTO dto, @MappingTarget Shop entity);
}
