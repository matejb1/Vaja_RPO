package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.NotificationDTO;
import com.mycompany.eshop.dto.ShopCodeDTO;
import com.mycompany.eshop.dto.ShopDetailsDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.NotificationService;
import com.mycompany.eshop.service.ShopService;
import io.swagger.v3.oas.annotations.media.ArraySchema;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.data.web.PageableDefault;
import org.springframework.data.web.PagedModel;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@PublicEndpoint
@RestController
@RequestMapping("/api/shops")
public class ShopResource {

    private final ShopService shopService;
    private final NotificationService notificationService;

    ShopResource(ShopService shopService, NotificationService notificationService) {
        this.shopService = shopService;
        this.notificationService = notificationService;
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Get all shops", content = {
        @Content(array = @ArraySchema(schema = @Schema(implementation = ShopDetailsDTO.class, description = "List of all shops")),
        mediaType = MediaType.APPLICATION_JSON_VALUE)
    })
    public ResponseEntity<List<ShopDetailsDTO>> getAllShops() {
        return ResponseEntity.ok(this.shopService.getAllShops());
    }

    @GetMapping(value = "/codes", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Get shop codes", content = {
        @Content(array = @ArraySchema(schema = @Schema(implementation = ShopCodeDTO.class, description = "List of shop codes")),
        mediaType = MediaType.APPLICATION_JSON_VALUE)
    })
    public ResponseEntity<List<ShopCodeDTO>> getShopCodes() {
        return ResponseEntity.ok(this.shopService.getShopCodes());
    }
    @GetMapping(value = "/{shopId}/notifications", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<PagedModel<NotificationDTO>> getNotificationsForShop(
        @PathVariable Long shopId,
        @ParameterObject @PageableDefault(size = 10, sort = "createdDate", direction = Sort.Direction.DESC) Pageable pageable
    ) {
        return ResponseEntity.ok(new PagedModel<>(notificationService.getNotificationsForShop(shopId, pageable)));
    }
}
