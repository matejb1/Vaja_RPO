package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Review;
import com.mycompany.eshop.dto.ItemReviewDTO;
import com.mycompany.eshop.dto.ReviewDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface ReviewMapper {
    @Mapping(target = "userId", source = "user.id")
    @Mapping(target = "itemId", source = "item.id")
    ReviewDTO toDto(Review entity);

    ItemReviewDTO toItemReviewDto(Review entity);

    @Mapping(target = "user", ignore = true)
    @Mapping(target = "item", ignore = true)
    Review toEntity(ReviewDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(ReviewDTO dto, @MappingTarget Review entity);
}
