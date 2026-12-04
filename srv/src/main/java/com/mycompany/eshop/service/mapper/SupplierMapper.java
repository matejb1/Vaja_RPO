package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Supplier;
import com.mycompany.eshop.dto.SupplierDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface SupplierMapper {
    SupplierDTO toDto(Supplier entity);

    Supplier toEntity(SupplierDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(SupplierDTO dto, @MappingTarget Supplier entity);
}
