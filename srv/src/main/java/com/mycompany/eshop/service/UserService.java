package com.mycompany.eshop.service;

import com.mycompany.eshop.domain.User;
import com.mycompany.eshop.dto.UserDTO;

public interface UserService {
    UserDTO syncCurrentUser();

    User getCurrentUser();
}
