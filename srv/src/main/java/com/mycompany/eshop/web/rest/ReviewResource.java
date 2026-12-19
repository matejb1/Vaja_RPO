package com.mycompany.eshop.web.rest;

import com.mycompany.eshop.dto.CreateReviewDTO;
import com.mycompany.eshop.dto.ItemReviewDTO;
import com.mycompany.eshop.security.PublicEndpoint;
import com.mycompany.eshop.service.ReviewService;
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
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/reviews")
public class ReviewResource {

    private final ReviewService reviewService;

    ReviewResource(ReviewService reviewService) {
        this.reviewService = reviewService;
    }

    /**
     * Javna paginirana lista ocen za item (brez podatkov o uporabnikih).
     * <p>
     * Primer: {@code GET /api/reviews/item/42?page=0&size=10&sort=createdDate,desc}
     */
    @PublicEndpoint
    @GetMapping(value = "/item/{itemId}", produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Pagable ratings")
    public PagedModel<ItemReviewDTO> getReviewsForItem(
        @PathVariable("itemId") long itemId,
        @ParameterObject @PageableDefault(size = 10, sort = "createdDate", direction = Sort.Direction.DESC) Pageable pageable
    ) {
        return new PagedModel<>(reviewService.getReviewsForItem(itemId, pageable));
    }

    /**
     * Dodajanje ocene za item. Zahteva prijavljenega uporabnika.
     */
    @PostMapping(value = "/item/{itemId}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    @ApiResponse(responseCode = "200", description = "Add rating")
    public ResponseEntity<ItemReviewDTO> addReview(@PathVariable("itemId") long itemId, @RequestBody CreateReviewDTO createReviewDTO) {
        return ResponseEntity.ok(reviewService.addReview(itemId, createReviewDTO));
    }
}
