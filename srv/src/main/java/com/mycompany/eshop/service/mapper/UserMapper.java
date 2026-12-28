package com.mycompany.eshop.service.mapper;

import com.mycompany.eshop.domain.Address;
import com.mycompany.eshop.domain.User;
import com.mycompany.eshop.dto.UserDetailsDTO;
import com.mycompany.eshop.dto.UserDTO;
import org.mapstruct.InheritConfiguration;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.MappingTarget;
import org.mapstruct.NullValuePropertyMappingStrategy;

@Mapper(componentModel = "spring", nullValuePropertyMappingStrategy = NullValuePropertyMappingStrategy.IGNORE)
public interface UserMapper {
    UserDTO toDto(User entity);

    @Mapping(target = "id", source = "user.id")
    @Mapping(target = "addressId", source = "address.id")
    @Mapping(target = "streetName", source = "address.streetName")
    @Mapping(target = "streetNumber", source = "address.streetNumber")
    @Mapping(target = "postalCode", source = "address.postalCode")
    @Mapping(target = "city", source = "address.city")
    UserDetailsDTO toDetailsDto(User user, Address address);

    @Mapping(target = "addresses", ignore = true)
    @Mapping(target = "orders", ignore = true)
    @Mapping(target = "cart", ignore = true)
    User toEntity(UserDTO dto);

    @InheritConfiguration(name = "toEntity")
    @Mapping(target = "id", ignore = true)
    void updateEntityFromDto(UserDTO dto, @MappingTarget User entity);
}
