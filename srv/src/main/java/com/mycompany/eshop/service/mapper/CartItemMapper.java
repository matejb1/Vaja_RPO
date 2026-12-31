package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.CartItem;
import com.mycompany.eshop.dto.CartItemDTO;
import com.mycompany.eshop.dto.CartItemDetailDTO;
import java.math.BigDecimal;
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

    @Mapping(target = "itemId", source = "item.id")
    @Mapping(target = "title", source = "item.title")
    @Mapping(target = "descriptionSl", source = "item.shortDescriptionSl")
    @Mapping(target = "descriptionEn", source = "item.shortDescriptionEn")
    @Mapping(target = "descriptionDe", source = "item.shortDescriptionDe")
    @Mapping(target = "image", source = "item.image")
    @Mapping(target = "stock", source = "item.stock")
    @Mapping(target = "totalPriceVat", expression = "java(lineTotal(entity.getItemPriceVat(), entity.getQuantity()))")
    @Mapping(target = "totalPriceNoVat", expression = "java(lineTotal(entity.getItemPriceNoVat(), entity.getQuantity()))")
    CartItemDetailDTO toDetailDto(CartItem entity);

    default BigDecimal lineTotal(BigDecimal price, int quantity) {
        return price == null ? null : price.multiply(BigDecimal.valueOf(quantity));
    }

    @Mapping(target = "cart", ignore = true)
    @Mapping(target = "item", ignore = true)
    CartItem toEntity(CartItemDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(CartItemDTO dto, @MappingTarget CartItem entity);
}
