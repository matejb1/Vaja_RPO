package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Cart;
import com.mycompany.eshop.dto.CartDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface CartMapper {
    @Mapping(target = "userId", source = "user.id")
    CartDTO toDto(Cart entity);

    @Mapping(target = "user", ignore = true)
    @Mapping(target = "items", ignore = true)
    @Mapping(target = "sessionKey", ignore = true)
    @Mapping(target = "expiresAt", ignore = true)
    Cart toEntity(CartDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(CartDTO dto, @MappingTarget Cart entity);
}
