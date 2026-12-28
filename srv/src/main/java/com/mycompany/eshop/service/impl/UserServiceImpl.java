package com.mycompany.eshop.service.impl;

import com.mycompany.eshop.domain.Address;
import com.mycompany.eshop.domain.User;
import com.mycompany.eshop.dto.UserDetailsDTO;
import com.mycompany.eshop.exception.BusinessErrorCode;
import com.mycompany.eshop.exception.RuleViolationException;
import com.mycompany.eshop.repository.AddressRepository;
import com.mycompany.eshop.repository.UserRepository;
import com.mycompany.eshop.security.SecurityUtils;
import com.mycompany.eshop.service.UserService;
import com.mycompany.eshop.service.mapper.UserMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


import java.util.Map;
import java.util.Optional;

@Service
@Transactional
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final UserMapper userMapper;

    private final AddressRepository addressRepository;

    UserServiceImpl(UserRepository userRepository, UserMapper userMapper, AddressRepository addressRepository) {
        this.userRepository = userRepository;
        this.userMapper = userMapper;
        this.addressRepository = addressRepository;
    }

    @Override
    public UserDetailsDTO syncCurrentUser() {
        Optional<String> usernameOpt = SecurityUtils.getCurrentUserLogin();
        if(usernameOpt.isEmpty()) {
            throw new RuleViolationException(BusinessErrorCode.USERNAME_REQUIRED);
        }
        String username = usernameOpt.get();
        if(username.isBlank()) {
            throw new RuleViolationException(BusinessErrorCode.USERNAME_CANNOT_BE_EMPTY);
        }
        Optional<User> userOpt = userRepository.findByUsername(username);
        User user;
        Address address;
        if (userOpt.isEmpty()) {
            user = new User();
            address = new Address();
            mapUserPropertiesFromToken(user, address);
        } else {
            user = userOpt.get();
            address = addressRepository.findByUserId(user.getId());
            if (address == null) {
                address = new Address();
                mapUserPropertiesFromToken(user, address);
            } else if (isUserPropertiesChanged(user, address)) {
                mapUserPropertiesFromToken(user, address);
            }
        }

        return userMapper.toDetailsDto(user, address);
    }

    @Override
    @Transactional(readOnly = true)
    public User getCurrentUser() {
        String username = SecurityUtils.getCurrentUserLogin()
            .orElseThrow(() -> new RuleViolationException(BusinessErrorCode.USERNAME_REQUIRED));
        if (username.isBlank()) {
            throw new RuleViolationException(BusinessErrorCode.USERNAME_CANNOT_BE_EMPTY);
        }
        return userRepository.findByUsername(username)
            .orElseThrow(() -> new RuleViolationException(BusinessErrorCode.USER_NOT_EXISTS, username));
    }

    private void mapUserPropertiesFromToken(User user, Address address) {
        Map<String, Object> claims = SecurityUtils.getCurrentUserClaims();

        String username = getClaim(claims, "preferred_username");
        String firstName = getClaim(claims, "given_name");
        String lastName = getClaim(claims, "family_name");
        String email = getClaim(claims, "email");
        String mobilePhone = getClaim(claims, "mobilePhone");

        String streetName = getClaim(claims, "streetName");
        String streetNumber = getClaim(claims, "streetNumber");
        String city = getClaim(claims, "city");
        String postalCode = getClaim(claims, "postalCode");

        user.setUsername(username);
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setPhone(mobilePhone);
        user.setEmail(email);

        address.setUser(user);
        address.setCity(city);
        address.setPostalCode(postalCode);
        address.setStreetName(streetName);
        address.setStreetNumber(streetNumber);

        userRepository.save(user);
        addressRepository.save(address);
    }

    private static boolean isUserPropertiesChanged(User user, Address address) {
        Map<String, Object> claims = SecurityUtils.getCurrentUserClaims();

        String firstName = getClaim(claims, "given_name");
        String lastName = getClaim(claims, "family_name");
        String email = getClaim(claims, "email");
        String mobilePhone = getClaim(claims, "mobilePhone");

        String streetName = getClaim(claims, "streetName");
        String streetNumber = getClaim(claims, "streetNumber");
        String city = getClaim(claims, "city");
        String postalCode = getClaim(claims, "postalCode");

        if (!firstName.isBlank() && !firstName.equals(user.getFirstName())) {
            return true;
        }
        if (!lastName.isBlank() && !lastName.equals(user.getLastName())) {
            return true;
        }
        if (!email.isBlank() && !email.equals(user.getEmail())) {
            return true;
        }
        if (!mobilePhone.isBlank() && !mobilePhone.equals(user.getPhone())) {
            return true;
        }
        if (!streetName.isBlank() && !streetName.equals(address.getStreetName())) {
            return true;
        }
        if (!streetNumber.isBlank() && !streetNumber.equals(address.getStreetNumber())) {
            return true;
        }
        if (!city.isBlank() && !city.equals(address.getCity())) {
            return true;
        }
        if (!postalCode.isBlank() && !postalCode.equals(address.getPostalCode())) {
            return true;
        }
        return false;
    }

    private static String getClaim(Map<String, Object> claims, String key) {
        Object value = claims.get(key);
        return value == null ? "" : value.toString();
    }
}
