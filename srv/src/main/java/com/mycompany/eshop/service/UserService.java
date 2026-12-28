package com.mycompany.eshop.service;

import com.mycompany.eshop.domain.User;
import com.mycompany.eshop.dto.UserDetailsDTO;

public interface UserService {
    UserDetailsDTO syncCurrentUser();

    User getCurrentUser();
}
