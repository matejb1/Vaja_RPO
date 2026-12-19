package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.criteria.ItemCriteria;
import com.mycompany.eshop.dto.ItemDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.ItemQueryService;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.data.web.PagedModel;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.http.MediaType;

@RestController
@RequestMapping("/api/items")
@PublicEndpoint
public class ItemResource {

    private final ItemQueryService itemQueryService;

    ItemResource(ItemQueryService itemQueryService) {
        this.itemQueryService = itemQueryService;
    }

    /**
     * Filtrirana in paginirana lista itemov.
     * <p>
     * Primer: {@code GET /api/items?page=0&size=20&sort=itemPriceVat,desc&title.contains=phone&brandId.in=1,2}
     * <p>
     * Odgovor: {@code { "content": [...], "page": { "size", "number", "totalElements", "totalPages" } }}
     */
    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Filtrirana stran itemov")
    public PagedModel<ItemDTO> getItems(
        @ParameterObject ItemCriteria criteria,
        @ParameterObject @PageableDefault(size = 20, sort = "id") Pageable pageable
    ) {
        return new PagedModel<>(itemQueryService.findByCriteria(criteria, pageable));
    }
}
