package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Brand;
import com.mycompany.eshop.dto.BrandDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface BrandMapper {
    BrandDTO toDto(Brand entity);

    Brand toEntity(BrandDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(BrandDTO dto, @MappingTarget Brand entity);
}
