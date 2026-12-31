package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Item;
import com.mycompany.eshop.dto.ItemDTO;
import com.mycompany.eshop.dto.ItemDetailDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface ItemMapper {
    @Mapping(target = "brandId", source = "brand.id")
    @Mapping(target = "categoryId", source = "category.id")
    @Mapping(target = "supplierId", source = "supplier.id")
    ItemDTO toDto(Item entity);

    @Mapping(target = "brandId", source = "brand.id")
    @Mapping(target = "categoryId", source = "category.id")
    @Mapping(target = "supplierId", source = "supplier.id")
    @Mapping(target = "brandLogo", source = "brand.logo")
    @Mapping(target = "avgRating", ignore = true)
    @Mapping(target = "idShop", ignore = true)
    @Mapping(target = "specifications", ignore = true)
    ItemDetailDTO toDetailDto(Item entity);

    @Mapping(target = "brand", ignore = true)
    @Mapping(target = "category", ignore = true)
    @Mapping(target = "supplier", ignore = true)
    @Mapping(target = "shopItems", ignore = true)
    @Mapping(target = "reviews", ignore = true)
    @Mapping(target = "specifications", ignore = true)
    @Mapping(target = "longDescriptionSl", ignore = true)
    @Mapping(target = "longDescriptionEn", ignore = true)
    @Mapping(target = "longDescriptionDe", ignore = true)
    @Mapping(target = "websiteUrl", ignore = true)
    @Mapping(target = "warranty", ignore = true)
    Item toEntity(ItemDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(ItemDTO dto, @MappingTarget Item entity);
}
