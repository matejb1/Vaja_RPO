package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.OrderStatusDTO;
import com.mycompany.eshop.dto.UserDTO;
import com.mycompany.eshop.service.UserService;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/user")
public class UserResource {

    private final UserService userService;

    UserResource(UserService userService) {
        this.userService = userService;
    }

    @GetMapping(path = "/sync-user", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Sync keycloak user to our db", content = {
        @Content( schema= @Schema(implementation = UserDTO.class, description = "User DTO"), mediaType =  MediaType.APPLICATION_JSON_VALUE )
    })
    public ResponseEntity<UserDTO> syncUser() {
        return ResponseEntity.ok(this.userService.syncCurrentUser());
    }

}
