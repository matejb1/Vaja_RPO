package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.criteria.ItemCriteria;
import com.mycompany.eshop.dto.ItemDTO;
import com.mycompany.eshop.dto.ItemDetailDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.ItemQueryService;
import com.mycompany.eshop.service.ItemService;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import org.springdoc.core.annotations.ParameterObject;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.data.web.PagedModel;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.http.MediaType;
import java.util.List;

@RestController
@RequestMapping("/api/items")
@PublicEndpoint
public class ItemResource {

    private final ItemQueryService itemQueryService;
    private final ItemService itemService;

    ItemResource(ItemQueryService itemQueryService, ItemService itemService) {
        this.itemQueryService = itemQueryService;
        this.itemService = itemService;
    }

    /**
     * Filtrirana in paginirana lista itemov.
     * <p>
     * Primer: {@code GET /api/items?page=0&size=20&sort=itemPriceVat,desc&title.contains=phone&brandId.in=1,2&shopId.equals=3}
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

    /**
     * Izpostavljeni (favorite) itemi, npr. za domačo stran.
     * <p>
     * Primer: {@code GET /api/items/favorites}
     */
    @GetMapping(value = "/favorites", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Izpostavljeni (favorite) itemi")
    public ResponseEntity<List<ItemDTO>> getFavoriteItems() {
        return ResponseEntity.ok(itemService.getFavoriteItems());
    }

    /**
     * Podrobnosti posameznega itema (vsi podatki + logo branda) za details page.
     * <p>
     * Primer: {@code GET /api/items/42}
     */
    @GetMapping(value = "/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Podrobnosti itema z logom branda")
    public ResponseEntity<ItemDetailDTO> getItem(@PathVariable("id") long id) {
        return ResponseEntity.ok(itemService.getItemDetail(id));
    }
}
