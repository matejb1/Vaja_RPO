package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Address;
import com.mycompany.eshop.dto.AddressDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface AddressMapper {
    @Mapping(target = "userId", source = "user.id")
    AddressDTO toDto(Address entity);

    @Mapping(target = "user", ignore = true)
    Address toEntity(AddressDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(AddressDTO dto, @MappingTarget Address entity);
}
