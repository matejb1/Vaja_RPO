package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.ItemSpecification;
import com.mycompany.eshop.dto.ItemSpecificationDTO;
import java.util.List;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface ItemSpecificationMapper {
    ItemSpecificationDTO toDto(ItemSpecification entity);

    List<ItemSpecificationDTO> toDtoList(List<ItemSpecification> entities);
}
